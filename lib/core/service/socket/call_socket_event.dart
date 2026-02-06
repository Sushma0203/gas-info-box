enum CallSocketEventType {
  incomingCall,
  callAccepted,
  callRejected,
  callEnded,
  sdpOffer,
  sdpAnswer,
  iceCandidate,
  error,
}

class CallSocketEvent {
  CallSocketEvent({required this.type, required this.payload});

  final CallSocketEventType type;
  final Map<String, dynamic> payload;
}
