import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:network_service/network/failure_state.dart';

class AbsPaginationState<T> {
  FailureState? failure;
  T? data;
  AbsNormalStatus absNormalStatus;
  int currentPage;
  int lastPage;
  int totalRecord;

  // Normal constructor
  AbsPaginationState({
    this.failure,
    this.data,
    this.absNormalStatus = AbsNormalStatus.initial,
    this.currentPage = 1,
    this.lastPage = 1,
    this.totalRecord = 0,
  });

  // Factory constructor for creating AbsPaginationState from a Map (deserialization)
  factory AbsPaginationState.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    return AbsPaginationState<T>(
      failure: json['failure'] != null
          ? FailureState.fromJson(json['failure'])
          : null,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      absNormalStatus: json['absNormalStatus'] ?? AbsNormalStatus.initial,
      currentPage: json['currentPage'] ?? 1,
      lastPage: json['lastPage'] ?? 1,
      totalRecord: json['totalRecord'] ?? 0,
    );
  }

  // Method to convert AbsPaginationState to a Map (serialization)
  Map<String, dynamic> toJson(
    T Function(T) toJsonT,
  ) {
    return {
      'failure': failure?.toJson(),
      'data': data != null ? toJsonT(data as T) : null,
      'absNormalStatus': absNormalStatus,
      'currentPage': currentPage,
      'lastPage': lastPage,
      'totalRecord': totalRecord,
    };
  }

  // CopyWith method to create a copy of the current instance with modified fields
  AbsPaginationState<T> copyWith({
    FailureState? failure,
    T? data,
    AbsNormalStatus? absNormalStatus,
    int? currentPage,
    int? lastPage,
    int? totalRecord,
  }) {
    return AbsPaginationState<T>(
      failure: failure ?? this.failure,
      data: data ?? this.data,
      absNormalStatus: absNormalStatus ?? this.absNormalStatus,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
      totalRecord: totalRecord ?? this.totalRecord,
    );
  }
}

AbsPaginationState<T> initialPaginationState<T>() =>
    AbsPaginationState<T>().copyWith(absNormalStatus: AbsNormalStatus.initial);

AbsPaginationState<T> refreshPaginationState<T>(T? data) =>
    AbsPaginationState<T>().copyWith(
      absNormalStatus: AbsNormalStatus.loading,
      data: data,
    );

AbsPaginationState<T> loadingPaginationState<T>(T? data) =>
    AbsPaginationState<T>()
        .copyWith(absNormalStatus: AbsNormalStatus.loading, data: data);
