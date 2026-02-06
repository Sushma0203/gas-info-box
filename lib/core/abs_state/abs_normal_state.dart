import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:network_service/network/failure_state.dart';

class AbsNormalState<T> {
  FailureState? failure;
  T? data;
  AbsNormalStatus absNormalStatus;

  // Normal constructor
  AbsNormalState({
    this.failure,
    this.data,
    this.absNormalStatus = AbsNormalStatus.initial,
  });

  // Factory constructor for creating AbsNormalState from a Map (deserialization)
  factory AbsNormalState.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    return AbsNormalState<T>(
      failure: json['failure'] != null
          ? FailureState.fromJson(json['failure'])
          : null,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      absNormalStatus: json['absNormalStatus'] ?? AbsNormalStatus.initial,
    );
  }

  // Method to convert AbsNormalState to a Map (serialization)
  Map<String, dynamic> toJson(
    T Function(T) toJsonT,
  ) {
    return {
      'failure': failure?.toJson(),
      'data': data != null ? toJsonT(data as T) : null,
      'absNormalStatus': absNormalStatus,
    };
  }

  // CopyWith method to create a copy of the current instance with modified fields
  AbsNormalState<T> copyWith({
    FailureState? failure,
    T? data,
    AbsNormalStatus? absNormalStatus,
  }) {
    return AbsNormalState<T>(
      failure: failure ?? this.failure,
      data: data ?? this.data,
      absNormalStatus: absNormalStatus ?? this.absNormalStatus,
    );
  }
}

AbsNormalState<T> initialState<T>() => AbsNormalState<T>().copyWith(
      absNormalStatus: AbsNormalStatus.initial,
    );

AbsNormalState<T> refreshState<T>(T? data) => AbsNormalState<T>()
    .copyWith(absNormalStatus: AbsNormalStatus.loading, data: data);

AbsNormalState<T> loadingState<T>(T? data) => AbsNormalState<T>()
    .copyWith(absNormalStatus: AbsNormalStatus.loading, data: data);
