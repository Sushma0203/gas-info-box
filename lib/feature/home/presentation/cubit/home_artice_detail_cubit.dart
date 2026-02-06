import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:network_service/network/failure_state.dart';

class HomeArticeDetailCubit extends BaseCubit<AbsNormalState<ArticleDao>> {
  HomeArticeDetailCubit() : super(initialState<ArticleDao>());

  void resetState() => emit(initialState<ArticleDao>());

  void fetchArticle({required int id}) async {
    emit(refreshState(null));
    AbsNormalState<ArticleDao> updatedState = await callApiForMap(
      absNormalState: state,
      apiCall: () => getIt<HomeRepo>().getArticleDetail(id: id),
      fromJson: ArticleDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
