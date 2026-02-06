import 'dart:async';
import 'dart:developer';

import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:gas_flutter/core/service/socket/call_socket_event.dart';
import 'package:gas_flutter/core/service/socket/socket_service.dart';
import 'package:gas_flutter/feature/call/data/manager/call_media_manager.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_direction.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_end_reason.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_participant.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_session.dart';
import 'package:gas_flutter/feature/call/domain/repository/call_repository.dart';

class CallRepositoryImpl implements CallRepository {
  CallRepositoryImpl({
    required this.socketService,
    required this.mediaManager,
  });

  final SocketService socketService;
  final CallMediaManager mediaManager;

  final _incomingSessionController = StreamController<CallSession>.broadcast();
  final _callTerminatedController = StreamController<void>.broadcast();
  final _callAcceptedController = StreamController<void>.broadcast();

  StreamSubscription<CallSocketEvent>? _socketEventsSub;
  String? _userId;
  String? _activeRoomCode;
  Completer<void>? _remoteDescriptionCompleter;
  bool _hasRemoteDescription = false;

  @override
  Stream<MediaStream?> get localStream$ => mediaManager.localStream$;

  @override
  Stream<MediaStream?> get remoteStream$ => mediaManager.remoteStream$;

  @override
  Stream<CallSession> get incomingSessions$ =>
      _incomingSessionController.stream;

  @override
  Stream<void> get callTerminated$ => _callTerminatedController.stream;

  @override
  Stream<void> get callAccepted$ => _callAcceptedController.stream;

  @override
  Future<void> initialize({required String userId}) async {
    _userId = userId;
    socketService.connect(userId);
    _socketEventsSub?.cancel();
    _socketEventsSub =
        socketService.callEvents.listen((event) => _handleSocketEvent(event));
  }

  Future<void> _handleSocketEvent(CallSocketEvent event) async {
    log('[CallRepository] event=${event.type} payload=${event.payload}');
    switch (event.type) {
      case CallSocketEventType.incomingCall:
        final session = _mapSession(event.payload, CallDirection.incoming);
        if (session != null) {
          _activeRoomCode = session.roomCode;
          _remoteDescriptionCompleter = Completer<void>();
          if (_hasRemoteDescription &&
              !(_remoteDescriptionCompleter?.isCompleted ?? true)) {
            _remoteDescriptionCompleter?.complete();
          } else {
            _hasRemoteDescription = false;
          }
          _incomingSessionController.add(session);
        }
        break;
      case CallSocketEventType.callAccepted:
        _callAcceptedController.add(null);
        break;
      case CallSocketEventType.callRejected:
        _callTerminatedController.add(null);
        unawaited(mediaManager.dispose());
        _activeRoomCode = null;
        _remoteDescriptionCompleter = null;
        _hasRemoteDescription = false;
        break;
      case CallSocketEventType.callEnded:
        _callTerminatedController.add(null);
        unawaited(mediaManager.dispose());
        _activeRoomCode = null;
        _remoteDescriptionCompleter = null;
        _hasRemoteDescription = false;
        break;
      case CallSocketEventType.sdpOffer:
        if (_canHandlePayload(event.payload)) {
          await mediaManager.setRemoteDescription(event.payload);
          _activeRoomCode ??= event.payload['roomCode']?.toString();
          _hasRemoteDescription = true;
          _remoteDescriptionCompleter ??= Completer<void>();
          if (!(_remoteDescriptionCompleter?.isCompleted ?? true)) {
            _remoteDescriptionCompleter?.complete();
          }
        }
        break;
      case CallSocketEventType.sdpAnswer:
        if (_canHandlePayload(event.payload)) {
          await mediaManager.setRemoteDescription(event.payload);
          _hasRemoteDescription = true;
          _callAcceptedController.add(null);
        }
        break;
      case CallSocketEventType.iceCandidate:
        if (_canHandlePayload(event.payload)) {
          final candidatePayload = event.payload['candidate'];
          if (candidatePayload is Map<String, dynamic>) {
            await mediaManager.addIceCandidate(candidatePayload);
          } else if (candidatePayload is Map) {
            await mediaManager
                .addIceCandidate(candidatePayload.cast<String, dynamic>());
          }
        }
        break;
      case CallSocketEventType.error:
        break;
    }
  }

  CallSession? _mapSession(
    Map<String, dynamic> payload,
    CallDirection direction,
  ) {
    log('[CallRepository] Mapping session from payload: $payload');

    final roomCode = payload['roomCode']?.toString();
    final callerId = payload['from']?.toString();
    final receiverId = payload['to']?.toString() ??
        _userId ??
        payload['receiverId']?.toString();
    if (roomCode == null || callerId == null || receiverId == null) {
      return null;
    }

    // Try multiple possible field names for caller name
    final callerName = payload['from']?.toString() ??
        payload['caller_name']?.toString() ??
        payload['fromName']?.toString() ??
        payload['from_name']?.toString() ??
        payload['senderName']?.toString() ??
        'Caller';

    // Try multiple possible field names for receiver name
    final receiverName = payload['receiverName']?.toString() ??
        payload['receiver_name']?.toString() ??
        payload['toName']?.toString() ??
        payload['to_name']?.toString() ??
        'Receiver';

    log('[CallRepository] Caller: $callerName (ID: $callerId), Receiver: $receiverName (ID: $receiverId)');

    final caller = CallParticipant(
      id: callerId,
      displayName: callerName,
      avatarUrl: payload['callerAvatar']?.toString() ??
          payload['caller_avatar']?.toString(),
    );
    final receiver = CallParticipant(
      id: receiverId,
      displayName: receiverName,
      avatarUrl: payload['receiverAvatar']?.toString() ??
          payload['receiver_avatar']?.toString(),
    );
    return CallSession(
      roomCode: roomCode,
      caller: caller,
      receiver: receiver,
      direction: direction,
      enableVideo: payload['enableVideo'] == true,
    );
  }

  bool _canHandlePayload(Map<String, dynamic> payload) {
    final roomCode =
        payload['roomCode']?.toString() ?? payload['room_code']?.toString();
    if (_activeRoomCode == null || roomCode == null) {
      return true;
    }
    return roomCode == _activeRoomCode;
  }

  @override
  Future<CallSession> startCall({
    required CallParticipant caller,
    required CallParticipant callee,
    required String roomCode,
    bool withVideo = false,
  }) async {
    await mediaManager.prepareLocalMedia(enableVideo: withVideo);
    mediaManager.setIceCandidateCallback((candidate) {
      socketService.sendIceCandidate(
        to: callee.id,
        roomCode: roomCode,
        candidate: {
          'candidate': candidate.candidate,
          'sdpMid': candidate.sdpMid,
          'sdpMLineIndex': candidate.sdpMLineIndex,
        },
      );
    });
    final offer = await mediaManager.createOffer();
    socketService.startCall(
      from: caller.id,
      to: callee.id,
      roomCode: roomCode,
      callerName: caller.displayName,
      callerAvatar: caller.avatarUrl,
      receiverName: callee.displayName,
      receiverAvatar: callee.avatarUrl,
    );
    socketService.sendSdpOffer(
      to: callee.id,
      roomCode: roomCode,
      sdp: offer.sdp ?? '',
    );

    final session = CallSession(
      roomCode: roomCode,
      caller: caller,
      receiver: callee,
      direction: CallDirection.outgoing,
      enableVideo: withVideo,
    );
    _activeRoomCode = roomCode;
    _remoteDescriptionCompleter = null;
    _hasRemoteDescription = false;
    return session;
  }

  @override
  Future<void> accept(CallSession session) async {
    _activeRoomCode = session.roomCode;

    if (!_hasRemoteDescription) {
      _remoteDescriptionCompleter ??= Completer<void>();
      log('[CallRepository] Waiting for remote description...');
      await _remoteDescriptionCompleter!.future;
      log('[CallRepository] Remote description received');
    }

    await mediaManager.prepareLocalMedia(enableVideo: session.enableVideo);

    mediaManager.setIceCandidateCallback((candidate) {
      socketService.sendIceCandidate(
        to: session.remoteParticipant.id,
        roomCode: session.roomCode,
        candidate: {
          'candidate': candidate.candidate,
          'sdpMid': candidate.sdpMid,
          'sdpMLineIndex': candidate.sdpMLineIndex,
        },
      );
    });

    final answer = await mediaManager.createAnswer();
    socketService.acceptCall(
      session.localParticipant.id,
      session.remoteParticipant.id,
      session.roomCode,
    );
    socketService.sendSdpAnswer(
      to: session.remoteParticipant.id,
      roomCode: session.roomCode,
      sdp: answer.sdp ?? '',
    );
  }

  // @override
  // Future<void> accept(CallSession session) async {
  //   await mediaManager.prepareLocalMedia(enableVideo: session.enableVideo);
  //   _activeRoomCode = session.roomCode;
  //   if (_remoteDescriptionCompleter != null) {
  //     await _remoteDescriptionCompleter!.future;
  //   }
  //   mediaManager.setIceCandidateCallback((candidate) {
  //     socketService.sendIceCandidate(
  //       to: session.remoteParticipant.id,
  //       roomCode: session.roomCode,
  //       candidate: {
  //         'candidate': candidate.candidate,
  //         'sdpMid': candidate.sdpMid,
  //         'sdpMLineIndex': candidate.sdpMLineIndex,
  //       },
  //     );
  //   });
  //   final answer = await mediaManager.createAnswer();
  //   socketService.acceptCall(
  //     session.localParticipant.id,
  //     session.remoteParticipant.id,
  //     session.roomCode,
  //   );
  //   socketService.sendSdpAnswer(
  //     to: session.remoteParticipant.id,
  //     roomCode: session.roomCode,
  //     sdp: answer.sdp ?? '',
  //   );
  // }

  @override
  Future<void> reject(CallSession session,
      {CallEndReason reason = CallEndReason.declined}) async {
    socketService.rejectCall(
      session.localParticipant.id,
      session.remoteParticipant.id,
    );
    _callTerminatedController.add(null);
    await mediaManager.dispose();
    _activeRoomCode = null;
  }

  @override
  Future<void> endCall(CallSession session,
      {CallEndReason reason = CallEndReason.completed}) async {
    socketService.endCall(
      session.remoteParticipant.id,
      roomCode: session.roomCode,
    );
    await mediaManager.dispose();
    _activeRoomCode = null;
    _callTerminatedController.add(null);
  }

  @override
  Future<void> toggleMute(bool mute) async {
    await mediaManager.toggleMute(mute);
  }

  @override
  Future<void> toggleSpeaker(bool useSpeaker) async {
    await mediaManager.toggleSpeaker(useSpeaker);
  }

  @override
  Future<void> swapCamera() async {
    await mediaManager.switchCamera();
  }

  @override
  Future<void> enableVideo(bool enabled) async {
    await mediaManager.enableVideo(enabled);
  }

  @override
  Future<void> dispose() async {
    await mediaManager.dispose();
    await _socketEventsSub?.cancel();
  }
}
