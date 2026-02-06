import 'dart:async';

import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_direction.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_end_reason.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_participant.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_session.dart';

abstract class CallRepository {
  Stream<MediaStream?> get localStream$;
  Stream<MediaStream?> get remoteStream$;
  Stream<CallSession> get incomingSessions$;
  Stream<void> get callTerminated$;
  Stream<void> get callAccepted$;

  Future<void> initialize({required String userId});
  Future<CallSession> startCall({
    required CallParticipant caller,
    required CallParticipant callee,
    required String roomCode,
    bool withVideo,
  });
  Future<void> accept(CallSession session);
  Future<void> reject(CallSession session, {CallEndReason reason});
  Future<void> endCall(CallSession session, {CallEndReason reason});
  Future<void> toggleMute(bool mute);
  Future<void> toggleSpeaker(bool useSpeaker);
  Future<void> swapCamera();
  Future<void> enableVideo(bool enabled);
  Future<void> dispose();
}
