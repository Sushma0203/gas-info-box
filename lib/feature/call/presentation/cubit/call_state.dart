import 'package:equatable/equatable.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_phase.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_session.dart';

class CallState extends Equatable {
  const CallState({
    required this.phase,
    required this.isMuted,
    required this.speakerOn,
    required this.isVideoEnabled,
    required this.showOverlay,
    required this.elapsed,
    this.session,
    this.localStream,
    this.remoteStream,
    this.errorMessage,
    this.isIncomingRinging = false,
  });

  factory CallState.initial() => CallState(
        phase: CallPhase.idle,
        isMuted: false,
        speakerOn: true,
        isVideoEnabled: false,
        showOverlay: false,
        elapsed: Duration.zero,
        session: null,
        localStream: null,
        remoteStream: null,
        errorMessage: null,
        isIncomingRinging: false,
      );

  final CallPhase phase;
  final CallSession? session;
  final bool isMuted;
  final bool speakerOn;
  final bool isVideoEnabled;
  final bool showOverlay;
  final Duration elapsed;
  final MediaStream? localStream;
  final MediaStream? remoteStream;
  final String? errorMessage;
  final bool isIncomingRinging;

  bool get hasActiveSession => session != null;

  CallState copyWith({
    CallPhase? phase,
    CallSession? session,
    bool? isMuted,
    bool? speakerOn,
    bool? isVideoEnabled,
    bool? showOverlay,
    Duration? elapsed,
    MediaStream? localStream,
    MediaStream? remoteStream,
    String? errorMessage,
    bool? isIncomingRinging,
    bool clearError = false,
    bool clearSession = false,
    bool clearLocalStream = false,
    bool clearRemoteStream = false,
  }) {
    return CallState(
      phase: phase ?? this.phase,
      session: clearSession ? null : session ?? this.session,
      isMuted: isMuted ?? this.isMuted,
      speakerOn: speakerOn ?? this.speakerOn,
      isVideoEnabled: isVideoEnabled ?? this.isVideoEnabled,
      showOverlay: showOverlay ?? this.showOverlay,
      elapsed: elapsed ?? this.elapsed,
      localStream: clearLocalStream ? null : localStream ?? this.localStream,
      remoteStream: clearRemoteStream ? null : remoteStream ?? this.remoteStream,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      isIncomingRinging: isIncomingRinging ?? this.isIncomingRinging,
    );
  }

  CallState clearSession() {
    return CallState.initial().copyWith(
      speakerOn: speakerOn,
      isMuted: isMuted,
    );
  }

  @override
  List<Object?> get props => [
        phase,
        session,
        isMuted,
        speakerOn,
        isVideoEnabled,
        showOverlay,
        elapsed,
        localStream,
        remoteStream,
        errorMessage,
        isIncomingRinging,
      ];
}
