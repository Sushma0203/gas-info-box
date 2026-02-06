import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:meta/meta.dart';
import 'package:network_service/network/failure_state.dart';

import '../../model/sifarish_form_module.dart';
import '../../repo/sifarish_repo.dart';
part 'sifarish_form_event.dart';
part 'sifarish_form_state.dart';

class SifarishFormBloc extends Bloc<SifarishFormEvent, SifarishFormStateImp> {
  SifarishFormBloc() : super(SifarishFormInitial()) {
    on<SifarishFormEvent>((event, emit) {});
    on<SifarishFormLoadingEvent>((event, emit) =>
        emit(state.copyWith(status: SifarishFormStatus.loading)));
    on<FetchDynamicFormEvent>(_onDynamicFormFetch);
  }

  SifarisRepoImpl _repo = SifarisRepoImpl();
  void _onDynamicFormFetch(FetchDynamicFormEvent event, emit) async {
    DynamicFailure response = await _repo.fetchSifarishDynamicForm(event.id);
    response.fold((l) {
      var data = l;
      if (data.data != null) {
        SifarishFormModel form = SifarishFormModel.fromJson(data.data);
        emit(state.copyWith(
          status: SifarishFormStatus.success,
          data: form.data,
        ));
      }
    },
        (r) => emit(
            state.copyWith(status: SifarishFormStatus.failure, failure: r)));
  }
}
