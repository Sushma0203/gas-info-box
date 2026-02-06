import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_direction.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_end_reason.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_participant.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_phase.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_session.dart';
import 'package:gas_flutter/feature/call/domain/repository/call_repository.dart';
import 'package:gas_flutter/feature/call/presentation/cubit/call_state.dart';
import 'package:gas_flutter/feature/call/presentation/service/call_tone_manager.dart';
import 'package:uuid/uuid.dart';

class CallCubit extends Cubit<CallState> {
  CallCubit({required this.repository, required this.toneManager})
      : super(CallState.initial());

  final CallRepository repository;
  final CallToneManager toneManager;
  final Uuid _uuid = const Uuid();

  CallParticipant? _selfParticipant;
  StreamSubscription? _incomingSessionSub;
  StreamSubscription? _localStreamSub;
  StreamSubscription? _remoteStreamSub;
  StreamSubscription? _callTerminatedSub;
  StreamSubscription? _callAcceptedSub;
  Timer? _timer;

  Future<void> initialize({required CallParticipant selfParticipant}) async {
    _selfParticipant = selfParticipant;
    await repository.initialize(userId: selfParticipant.id);
    _localStreamSub ??= repository.localStream$.listen((stream) {
      emit(state.copyWith(localStream: stream));
    });
    _remoteStreamSub ??= repository.remoteStream$.listen((stream) {
      debugPrint('[CallCubit] remote stream update -> ${stream != null}');
      final shouldEnterCall = stream != null &&
          state.phase != CallPhase.inCall &&
          state.session != null;
      if (shouldEnterCall) {
        _startTimer();
        unawaited(toneManager.stop());
      }
      emit(
        state.copyWith(
          remoteStream: stream,
          phase: shouldEnterCall ? CallPhase.inCall : state.phase,
        ),
      );
    });
    _incomingSessionSub ??=
        repository.incomingSessions$.listen(_handleIncomingSession);
    _callTerminatedSub ??= repository.callTerminated$.listen((_) async {
      _stopTimer();
      await toneManager.stop();
      emit(
        state.copyWith(
          phase: CallPhase.completed,
          showOverlay: false,
          clearSession: true,
          clearLocalStream: true,
          clearRemoteStream: true,
        ),
      );
    });
    _callAcceptedSub ??= repository.callAccepted$.listen((_) async {
      debugPrint('[CallCubit] call accepted event received');
      if (state.phase != CallPhase.inCall) {
        _startTimer();
        await toneManager.stop();
        emit(state.copyWith(phase: CallPhase.inCall));
      }
    });
  }

  Future<void> startOutgoingCall({
    required CallParticipant callee,
    bool withVideo = false,
  }) async {
    final caller = _selfParticipant;
    if (caller == null) {
      throw StateError('Call service not initialised');
    }

    final session = CallSession(
      roomCode: _uuid.v4(),
      caller: caller,
      receiver: callee,
      direction: CallDirection.outgoing,
      enableVideo: withVideo,
    );

    emit(
      state.copyWith(
        session: session,
        phase: CallPhase.connecting,
        showOverlay: true,
        isIncomingRinging: false,
        isVideoEnabled: withVideo,
        elapsed: Duration.zero,
        clearError: true,
      ),
    );
    await toneManager.playOutgoingTone();

    try {
      final createdSession = await repository.startCall(
        caller: caller,
        callee: callee,
        roomCode: session.roomCode,
        withVideo: withVideo,
      );
      emit(state.copyWith(session: createdSession, phase: CallPhase.ringing));
    } catch (error) {
      await toneManager.stop();
      emit(
        state.copyWith(
          phase: CallPhase.failed,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> acceptIncomingCall() async {
    final session = state.session;
    if (session == null) return;
    emit(
      state.copyWith(
        phase: CallPhase.accepted,
        isIncomingRinging: false,
      ),
    );
    await toneManager.stop();
    await repository.accept(session);
    _startTimer();
    emit(state.copyWith(phase: CallPhase.inCall));
  }

  Future<void> rejectIncomingCall({
    CallEndReason reason = CallEndReason.declined,
  }) async {
    final session = state.session;
    if (session == null) return;
    await toneManager.stop();
    await repository.reject(session, reason: reason);
    emit(
      state.copyWith(
        phase: CallPhase.ending,
        showOverlay: false,
        clearSession: true,
        clearLocalStream: true,
        clearRemoteStream: true,
      ),
    );
  }

  Future<void> endCurrentCall({
    CallEndReason reason = CallEndReason.completed,
  }) async {
    final session = state.session;
    if (session == null) {
      return;
    }
    emit(state.copyWith(phase: CallPhase.ending));
    await toneManager.stop();
    await repository.endCall(session, reason: reason);
    _stopTimer();
    emit(
      state.copyWith(
        phase: CallPhase.completed,
        showOverlay: false,
        clearSession: true,
        clearLocalStream: true,
        clearRemoteStream: true,
      ),
    );
  }

  Future<void> toggleMute() async {
    final next = !state.isMuted;
    await repository.toggleMute(next);
    emit(state.copyWith(isMuted: next));
  }

  Future<void> toggleSpeaker() async {
    final next = !state.speakerOn;
    await repository.toggleSpeaker(next);
    emit(state.copyWith(speakerOn: next));
  }

  Future<void> toggleVideo() async {
    final next = !state.isVideoEnabled;
    await repository.enableVideo(next);
    emit(state.copyWith(isVideoEnabled: next));
  }

  Future<void> switchCamera() async {
    await repository.swapCamera();
  }

  void _handleIncomingSession(CallSession session) {
    debugPrint('[CallCubit] Incoming call from: ${session.caller.displayName}');

    // Ensure clean state for new incoming call - EMIT IMMEDIATELY
    emit(
      state.copyWith(
        session: session,
        isVideoEnabled: session.enableVideo,
        phase: CallPhase.ringing,
        showOverlay: true,
        isIncomingRinging: true,
        elapsed: Duration.zero,
        clearError: true,
        clearLocalStream: true, // Clear any previous streams
        clearRemoteStream: true,
      ),
    );

    // Play tone AFTER emitting state so UI shows first
    unawaited(toneManager.stop());
    unawaited(toneManager.playIncomingTone());
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      emit(state.copyWith(elapsed: Duration(seconds: timer.tick)));
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
    emit(state.copyWith(elapsed: Duration.zero));
  }

  @override
  Future<void> close() async {
    _timer?.cancel();
    await _incomingSessionSub?.cancel();
    await _localStreamSub?.cancel();
    await _remoteStreamSub?.cancel();
    await _callTerminatedSub?.cancel();
    await _callAcceptedSub?.cancel();
    await toneManager.dispose();
    await repository.dispose();
    return super.close();
  }
}
