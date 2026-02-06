import 'dart:async';
import 'dart:developer';

import 'package:gas_flutter/core/service/socket/call_socket_event.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  SocketService._internal();
  static final SocketService instance = SocketService._internal();

  static const _signalingUrl =
      'http://signaling.gasnepal.com.np:3000/';

  IO.Socket? _socket;
  String? _userId;
  final _callEventController = StreamController<CallSocketEvent>.broadcast();

  Stream<CallSocketEvent> get callEvents => _callEventController.stream;

  bool get isConnected => _socket?.connected ?? false;

  void connect(String userId) {
    _userId = userId;
    if (_socket != null && _socket!.connected) {
      return;
    }

    _socket = IO.io(
      _signalingUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .build(),
    );

    _registerCoreHandlers();

    _socket?.connect();
  }

  void _registerCoreHandlers() {
    _socket?.onConnect((_) {
      log('Connected to signaling server');
      if (_userId != null) {
        log('[SocketService] registering user=$_userId');
        _socket?.emit('register', _userId);
      }
      _registerCallHandlers();
    });

    _socket?.onDisconnect((_) {
      log('Disconnected from signaling server');
    });

    _socket?.onError((error) {
      log('Socket error: $error');
      _callEventController.add(
        CallSocketEvent(
          type: CallSocketEventType.error,
          payload: {'message': error.toString()},
        ),
      );
    });
  }

  void _registerCallHandlers() {
    void register(String event, CallSocketEventType type) {
      _socket?.off(event);
      _socket?.on(event, (data) {
        log('[SocketService] event=$event payload=$data');
        _callEventController.add(
          CallSocketEvent(
            type: type,
            payload: _normalizePayload(data),
          ),
        );
      });
    }

    register('incoming_call', CallSocketEventType.incomingCall);
    register('call_accepted', CallSocketEventType.callAccepted);
    register('call_rejected', CallSocketEventType.callRejected);
    register('call_ended', CallSocketEventType.callEnded);
    register('sdp_offer', CallSocketEventType.sdpOffer);
    register('sdp_answer', CallSocketEventType.sdpAnswer);
    register('ice_candidate', CallSocketEventType.iceCandidate);
  }

  Map<String, dynamic> _normalizePayload(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data;
    }
    if (data is Map) {
      return data.map(
        (key, value) => MapEntry(key.toString(), value),
      );
    }
    return {'raw': data};
  }

  void startCall({
    required String from,
    required String to,
    required String roomCode,
    String? callerName,
    String? callerAvatar,
    String? receiverName,
    String? receiverAvatar,
  }) {
    _socket?.emit('start_call', {
      'from': from,
      'to': to,
      'roomCode': roomCode,
      if (callerName != null) 'callerName': callerName,
      if (callerAvatar != null) 'callerAvatar': callerAvatar,
      if (receiverName != null) 'receiverName': receiverName,
      if (receiverAvatar != null) 'receiverAvatar': receiverAvatar,
    });
  }

  void acceptCall(String from, String to, String roomCode) {
    _socket?.emit('accept_call', {
      'from': from,
      'to': to,
      'roomCode': roomCode,
    });
  }

  void rejectCall(String from, String to) {
    _socket?.emit('reject_call', {
      'from': from,
      'to': to,
    });
  }

  void endCall(String to, {String? roomCode}) {
    _socket?.emit('end_call', {
      'to': to,
      if (roomCode != null) 'roomCode': roomCode,
    });
  }

  void sendSdpOffer({
    required String to,
    required String roomCode,
    required String sdp,
  }) {
    _socket?.emit('sdp_offer', {
      'from': _userId,
      'to': to,
      'roomCode': roomCode,
      'sdp': sdp,
      'type': 'offer',
    });
  }

  void sendSdpAnswer({
    required String to,
    required String roomCode,
    required String sdp,
  }) {
    _socket?.emit('sdp_answer', {
      'from': _userId,
      'to': to,
      'roomCode': roomCode,
      'sdp': sdp,
      'type': 'answer',
    });
  }

  void sendIceCandidate({
    required String to,
    required String roomCode,
    required Map<String, dynamic> candidate,
  }) {
    _socket?.emit('ice_candidate', {
      'from': _userId,
      'to': to,
      'roomCode': roomCode,
      'candidate': candidate,
    });
  }

  void dispose() {
    _socket?.dispose();
    _socket = null;
  }
}
