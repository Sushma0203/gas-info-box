import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/department/presentation/widget/department_detail_tabview_widget.dart';

abstract class HomeRepo {
  FutureDynamicFailure fetchImageSliders({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  });

  //
  FutureDynamicFailure fetchTotalWards({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  });

  FutureDynamicFailure fetchWardDetails({
    bool isToRefresh = false,
    required int wardId,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  });

  // rules and regulation
  FutureDynamicFailure getDoitLaws({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  });

  FutureDynamicFailure getRepresentative({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  });

  FutureDynamicFailure fetchIntroduction({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  });

  FutureDynamicFailure getEmployee({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  });

  FutureDynamicFailure getImportantPlaces({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  });

  FutureDynamicFailure getEmergencyNumbers({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  });

  FutureDynamicFailure getDoItPlanAndBudget({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  });

  FutureDynamicFailure fetchContactInfo({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  });

  FutureDynamicFailure getArticleList({
    bool isToRefresh = false,
    DeparmentWardWiseNews? deparmentWiseNews,
    required PaginationFilterParamModel queryFilter,
  });
  FutureDynamicFailure getDoitArticle({
    bool isToRefresh = false,
    PaginationFilterParamModel? queryFilter,
  });

  FutureDynamicFailure getArticleDetail({
    required int id,
  });

  FutureDynamicFailure fetchSummaryData();

  FutureDynamicFailure getNoticeList({
    bool isToRefresh = false,
    DeparmentWardWiseNews? deparmentWiseNews,
  });

  FutureDynamicFailure getNoticeDetail({
    required String id,
  });
  FutureDynamicFailure fetchWadaPatra({
    required PaginationFilterParamModel queryFilter,
  });
  FutureDynamicFailure fetchPalikaInfo();

  FutureDynamicFailure fetchNewsStroy();
}
