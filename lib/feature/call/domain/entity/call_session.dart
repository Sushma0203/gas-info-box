import 'package:gas_flutter/feature/call/domain/entity/call_direction.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_participant.dart';

class CallSession {
  const CallSession({
    required this.roomCode,
    required this.caller,
    required this.receiver,
    required this.direction,
    this.enableVideo = false,
  });

  final String roomCode;
  final CallParticipant caller;
  final CallParticipant receiver;
  final CallDirection direction;
  final bool enableVideo;

  CallParticipant get localParticipant =>
      direction == CallDirection.outgoing ? caller : receiver;

  CallParticipant get remoteParticipant =>
      direction == CallDirection.outgoing ? receiver : caller;

  CallSession copyWith({
    String? roomCode,
    CallParticipant? caller,
    CallParticipant? receiver,
    CallDirection? direction,
    bool? enableVideo,
  }) {
    return CallSession(
      roomCode: roomCode ?? this.roomCode,
      caller: caller ?? this.caller,
      receiver: receiver ?? this.receiver,
      direction: direction ?? this.direction,
      enableVideo: enableVideo ?? this.enableVideo,
    );
  }
}
