import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/education/data/repo/education_repo.dart';
import 'package:gas_flutter/feature/education/domain/education_model.dart';
import 'package:gas_flutter/feature/educational/data/repo/educational_repo.dart';
import 'package:gas_flutter/feature/educational/domain/educational_model.dart';
import 'package:injectable/injectable.dart';

// part 'educational_list_state.dart';

@lazySingleton
class EducationalListCubit
    extends BaseCubit<AbsPaginationState<List<EducationalModel>>> {
  EducationalListCubit() : super(initialPaginationState());

void fetchEducationalList({bool isToRefresh = true}) async {
  final updatedState = await callApiForPagination(
    absPaginationState: state,
    apiCall: () => getIt<EducationalRepository>().fetchEducationalList(),
    isToRefresh: isToRefresh,
    fromJson: (json) {
      // print("📌 RAW API ITEM JSON → $json");   // <-- PRINT EACH ITEM
      return EducationalModel.fromJson(json);
    },
    onSuccess: (val) {
      // print("✅ API SUCCESS, RECEIVED LIST → $val");
    },
    onFailure: (err) {
      print("❌ API FAILED → $err");
    },
  );

  emit(updatedState);
}

}
