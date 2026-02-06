import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NewsStoryCubit extends BaseCubit<AbsNormalState<List<ArticleDao>>> {
  NewsStoryCubit() : super(initialState<List<ArticleDao>>());

  void resetNewsStoryState() => emit(initialState<List<ArticleDao>>());

  void fetchArticle({
    bool isToRefresh = false,
  }) async {
    if (isToRefresh) {
      emit(refreshState(null));
    }
    AbsNormalState<List<ArticleDao>> updatedState = await callApiForList(
      absNormalState: state,
      apiCall: () => getIt<HomeRepo>().fetchNewsStroy(),
      fromJson: ArticleDao.fromJson,
      onSuccess: () {},
      onFailure: (r) {},
    );

    emit(updatedState);
  }
}
