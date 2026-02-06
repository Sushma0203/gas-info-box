// import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
// import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
// import 'package:gas_flutter/core/di/di_injectable.dart';
// import 'package:gas_flutter/feature/gunaso/data/repo/gunaso_repo.dart';
// import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_dao.dart';
// import 'package:injectable/injectable.dart';
// import 'package:network_service/network/failure_state.dart';

// class AdminGunasoForwardMembersListCubit
//     extends BaseCubit<AbsPaginationState<List<GunasoDao>>> {
//   AdminGunasoForwardMembersListCubit() : super(initialPaginationState());

//   Future<void> fetchMembersList({bool isToRefresh = false}) async {
//     if (isToRefresh) {
//       emit(
//         refreshPaginationState(null),
//       );
//     }
//     AbsPaginationState<List<GunasoDao>> updatedState =
//         await callApiForPagination(
//       absPaginationState: state,
//       apiCall: () => getIt<GunasoRepo>().fetchGunasoList(),
//       fromJson: GunasoDao.fromJson,
//       onSuccess: (val) {},
//       onFailure: (FailureState r) {},
//       isToRefresh: isToRefresh,
//     );

//     emit(updatedState);
//   }
// }
