import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../model/filter_sifaris_model.dart';

part 'filter_sifaris_event.dart';
part 'filter_sifaris_state.dart';

@lazySingleton
class FilterSifarisBloc extends Bloc<FilterSifarisEvent, FilterSifarisImp> {
  FilterSifarisBloc() : super(FilterSifarisInitial()) {
    on<FilterSifarisEvent>((event, emit) {});

    on<ApplySifarishFilterEvent>((_applySifarishFilter));
    on<ResetSifarishFilterEvent>((_resetSifarishFilter));
  }

  void _applySifarishFilter(ApplySifarishFilterEvent event, emit) {
    emit(
      state.copyWith(filterModel: event.filterModel),
    );
  }

  void _resetSifarishFilter(ResetSifarishFilterEvent event, emit) {
    emit(
      state.copyWith(
        filterModel: FilterSifarisModel(),
      ),
    );
  }

  bool get isFilterApplied {
    return state.filterModel?.byDateOfRegistraion != null ||
            state.filterModel?.fromDateOfRegistration != null ||
            state.filterModel?.sifarisType != null
        ? true
        : false;
  }
}
