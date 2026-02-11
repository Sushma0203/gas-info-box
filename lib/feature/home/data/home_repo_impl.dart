import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/department/presentation/widget/department_detail_tabview_widget.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

interface class HomeRoutes {
  final String articleListUrl = '/articleList';
  final String noticeListUrl = '/noticeList';
}

@LazySingleton(as: HomeRepo)
class HomeRepoImpl implements HomeRepo {
  static const String baseUrl = 'https://www.gokarneshwormun.gov.np';

  static final String _introductionUrl = '$baseUrl/introduction-api';
  static final String _fetchTotalWards = '/wardList';

  static const gunasoHost = "$baseUrl/mero_gunaso/";
  static const _doItPlanAndBudget = "$baseUrl/articles-api";
  static const _doItLaw = "$baseUrl/documents-api/";
  static const _doitEmergencyNumbers = "$baseUrl/emergency-numbers-api";
  static const _doitEmployees = "$baseUrl/staff-api/";
  static const _doitImportantPlace = "$baseUrl/important-places-api/";
  static const _doItElectedOfficials = "$baseUrl/elected-officials-api/";

  static final String _contactApi = '$baseUrl/contact-api';
  // static final String _fetchSliders = '/slider-api'; //
  static final String _fetchSLider = '$baseUrl/slider-api';
  static final String _news = "$baseUrl/articles-api";
  static final String _palikaInfo = "$baseUrl/palikaInfo";
  static final String _newsStory = "/featured_articles";

  HomeRoutes get homeRoutes => HomeRoutes();

  @override
  FutureDynamicFailure fetchIntroduction({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _introductionUrl,
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure fetchSummaryData() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: "${dotenv.get('BASE_URL')}totalCount",
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure fetchTotalWards({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _fetchTotalWards,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure fetchWardDetails({
    bool isToRefresh = false,
    required int wardId,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_fetchTotalWards/$wardId',
      apiMethods: ApiMethods.get,
      isToRefresh: true,
    );
  }

  @override
  FutureDynamicFailure getDoItPlanAndBudget({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _doItPlanAndBudget,
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure getDoitLaws({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _doItLaw,
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure getEmergencyNumbers({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _doitEmergencyNumbers,
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure getEmployee({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _doitEmployees,
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure getImportantPlaces({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _doitImportantPlace,
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure getRepresentative({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _doItElectedOfficials,
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure fetchContactInfo({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  }) async {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _contactApi,
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure fetchImageSliders({
    bool isToRefresh = false,
    Function(bool, bool)? additionCallback,
    bool isToLoadDataAtInitialState = false,
  }) async {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _fetchSLider,
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure getArticleList({
    bool isToRefresh = false,
    DeparmentWardWiseNews? deparmentWiseNews,
    required PaginationFilterParamModel queryFilter,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: homeRoutes.articleListUrl,
      apiMethods: ApiMethods.get,
      queryParams: queryFilter.toJson()
        ..addAll(deparmentWiseNews?.toJson() ?? {}),
      isToRefresh: isToRefresh,
    );
  }

  @override
  FutureDynamicFailure getArticleDetail({
    required int id,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '${homeRoutes.articleListUrl}/$id',
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure getNoticeDetail({
    required String id,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '${homeRoutes.noticeListUrl}/$id',
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure getNoticeList({
    bool isToRefresh = false,
    DeparmentWardWiseNews? deparmentWiseNews,
  }) {
    return getIt<BaseApiRequest>().getResponse(
        endPoint: homeRoutes.noticeListUrl,
        apiMethods: ApiMethods.get,
        isToRefresh: isToRefresh,
        isToCache: true,
        queryParams: deparmentWiseNews?.toJson());
  }

  @override
  FutureDynamicFailure fetchWadaPatra({
    required PaginationFilterParamModel queryFilter,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '/serviceType',
      apiMethods: ApiMethods.get,
      queryParams: PaginationFilterParamModel()
          .copyWith(
            rowsPerPage: 100,
          )
          .toJson(),
      isToRefresh: true,
      // isToCache: true,
    );
  }

  @override
  FutureDynamicFailure getDoitArticle(
      {bool isToRefresh = false, PaginationFilterParamModel? queryFilter}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _news,
      apiMethods: ApiMethods.get,
      queryParams: queryFilter?.toJson(),
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure fetchPalikaInfo() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _palikaInfo,
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure fetchNewsStroy() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _newsStory,
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }
}
