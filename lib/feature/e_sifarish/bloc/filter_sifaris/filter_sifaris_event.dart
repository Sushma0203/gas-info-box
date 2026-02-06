part of 'filter_sifaris_bloc.dart';

abstract class FilterSifarisEvent {}

class ApplySifarishFilterEvent extends FilterSifarisEvent {
  final FilterSifarisModel filterModel;
  ApplySifarishFilterEvent({
    required this.filterModel,
  });
}

class ResetSifarishFilterEvent extends FilterSifarisEvent {}

class FetchSifarishListEvent extends FilterSifarisEvent {}
