import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/doit_news_model.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:gas_flutter/feature/home/domain/model/emegency_number_model.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

class DoitNewsCubit extends BaseCubit<AbsNormalState<List<NewsModel>>> {
  DoitNewsCubit() : super(initialState<List<NewsModel>>());

  void resetState() => emit(initialState<List<NewsModel>>());

  void fetchNewsModelber({bool isToRefresh = false}) async {
    if (isToRefresh) {
      emit(refreshState(null));
    }
    AbsNormalState<List<NewsModel>> updatedState = await callApiForList(
      absNormalState: state,
      apiCall: () => getIt<HomeRepo>().getDoitArticle(
        isToRefresh: isToRefresh,
      ),
      fromJson: NewsModel.fromJson,
      onSuccess: () {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
