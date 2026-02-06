part of 'sifaris_list_bloc.dart';

abstract class SifarisListEvent {}

class LoadingEvent extends SifarisListEvent {}

class FetchSifarishEvent extends SifarisListEvent {
  bool isToRefresh;
  String status;
  FetchSifarishEvent({
    this.isToRefresh = false,
    required this.status,
  });
}

class ApplyFilterSifarisEvent extends SifarisListEvent {
  FilterSifarisModel filterSifarisModel;

  ApplyFilterSifarisEvent({required this.filterSifarisModel});
}
