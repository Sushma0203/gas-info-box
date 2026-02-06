part of 'filter_sifaris_bloc.dart';

abstract class FilterSifarisState extends Equatable {
  final FilterSifarisModel? filterModel;

  const FilterSifarisState({required this.filterModel});

  @override
  List<Object?> get props => [filterModel];
}

class FilterSifarisImp extends FilterSifarisState {
  FilterSifarisImp({required super.filterModel});

  FilterSifarisImp copyWith({
    FilterSifarisModel? filterModel,
  }) {
    return FilterSifarisImp(
      filterModel: filterModel ?? this.filterModel,
    );
  }
}

class FilterSifarisInitial extends FilterSifarisImp {
  FilterSifarisInitial() : super(filterModel: FilterSifarisModel());
}
