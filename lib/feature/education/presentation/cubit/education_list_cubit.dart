import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/education/data/repo/education_repo.dart';
import 'package:gas_flutter/feature/education/domain/education_model.dart';
import 'package:injectable/injectable.dart';

part 'education_list_state.dart';

@lazySingleton
class EducationListCubit
    extends BaseCubit<AbsPaginationState<List<EducationModel>>> {
  EducationListCubit() : super(initialPaginationState());

  void fetchEducationList() async {
    final updatedState = await callApiForPagination(
        absPaginationState: state,
        apiCall: () => getIt<EducationRepo>().fetchEducationList(),
        isToRefresh: true,
        fromJson: EducationModel.fromJson,
        onSuccess: (val) {},
        onFailure: (fai) {});

    emit(updatedState);
  }
}
