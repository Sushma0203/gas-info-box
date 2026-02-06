import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/department/presentation/widget/department_detail_tabview_widget.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class HomeArticleListCubit
    extends BaseCubit<AbsPaginationState<List<ArticleDao>>> {
  HomeArticleListCubit() : super(initialPaginationState<List<ArticleDao>>());

  void resetState() => emit(initialPaginationState<List<ArticleDao>>());

  void fetchArticle({
    bool isToRefresh = false,
    DeparmentWardWiseNews? deparmentwiseNews,
  }) async {
    if (isToRefresh) {
      emit(refreshPaginationState(null));
    }
    AbsPaginationState<List<ArticleDao>> updatedState =
        await callApiForPagination(
      isToRefresh: isToRefresh,
      absPaginationState: state,
      apiCall: () => getIt<HomeRepo>().getArticleList(
        queryFilter: PaginationFilterParamModel().copyWith(
          currentPage: state.currentPage,
          rowsPerPage: 1000,
        ),
        isToRefresh: isToRefresh,
        deparmentWiseNews: deparmentwiseNews,
      ),
      fromJson: ArticleDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
