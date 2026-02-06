abstract class StreamflowState {}

class StreamflowLoading extends StreamflowState {}

class StreamflowLoaded extends StreamflowState {
  final List hourly;
  final List daily;
  final thresholds;

  StreamflowLoaded({
    required this.hourly,
    required this.daily,
    required this.thresholds,
  });
}

class StreamflowError extends StreamflowState {
  final String message;
  StreamflowError(this.message);
}
