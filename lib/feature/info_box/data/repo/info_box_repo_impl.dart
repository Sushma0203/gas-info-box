import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dto/emergecy_alert_dto.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/save_news_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/request_planning_dto.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/request_suggestion_dto.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/respond_planning_dto.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/respond_suggestion_dto.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

@LazySingleton(as: InfoBoxRepo)
class InfoBoxRepoImpl implements InfoBoxRepo {
  final String _employeUrl = '/karmachariList';
  final String _janapratinidhi = '/janapratinidhiList';
  final String _palikaInfo = '/palikaInfo';
  final String _emergencyTypeListUrl = '/emergencyTypeList';
  final String _requestEmergencyAlertUrl = '/requestEmergencyAlert';
  final String _requestPlanning = '/requestPlanning';
  final String _requestSuggestion = '/requestSuggestion';

  final String _serviceAreaList = '/mst-service-area';
  final String _programLevelList = '/mst-program-level';

  final String _suggestionTopicList = '/mst-suggestion-topic';
  final String _planningList = '/planning-list';
  final String _suggestionList = '/suggestion-list';
  final String _faqList = '/faqList';
  final String _respondPlanning = '/progressPlanningStatus';
  final String _respondSuggestion = '/progressSuggestionStatus';
  final String _emergencyAlertList = '/emergencyAlertList';

  final String _respondEmergencyAlert = '/progressemergencyAlertStatus';

  final String _suggestionProgress = '/progressLogSuggestion';
  final String _planningProgress = '/progressLogPlanning';
  final String progressLogEmergencyAlert = '/progressLogEmergencyAlert';
  final String saveNewsApi = '/saveNews';

  // final String   = '/requestSuggestion';

  @override
  FutureDynamicFailure fetchEmployee({
    required PaginationFilterParamModel queryParam,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _employeUrl,
      queryParams: queryParam.toJson(),
      apiMethods: ApiMethods.get,
      // isToCache: true,
      isToRefresh: queryParam.isToRefresh,
    );
  }

  @override
  FutureDynamicFailure fetchEmployeesDetails({
    required String id,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_employeUrl/$id',
      apiMethods: ApiMethods.get,
      isToRefresh: true,
    );
  }

  @override
  FutureDynamicFailure fetchRepresentatives({
    required PaginationFilterParamModel queryParam,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _janapratinidhi,
      apiMethods: ApiMethods.get,
      // isToCache: true,
      queryParams: queryParam.toJson(),

      isToRefresh: true ?? queryParam.isToRefresh,
    );
  }

  @override
  FutureDynamicFailure fetchRepresentativesDetails({
    required String id,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_janapratinidhi/$id',
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure fetchPalikaInfo() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _palikaInfo,
      apiMethods: ApiMethods.get,
      isToRefresh: true,
    );
  }

  @override
  FutureDynamicFailure fetchEmergencyAlertList() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _emergencyTypeListUrl,
      apiMethods: ApiMethods.get,
      isToCache: true,
    );
  }

  @override
  FutureDynamicFailure requestEmergencyAlert({
    required EmergecyAlertDto dto,
  }) {
    return dto.image?.path.isEmpty ?? true
        ? getIt<BaseApiRequest>().getResponse(
            endPoint: _requestEmergencyAlertUrl,
            apiMethods: ApiMethods.post,
            body: dto.toJson(),
          )
        : getIt<BaseApiRequest>().uploadAnySingleFile(
            loadingIndicatorCallBack: () {},
            file: dto.image!,
            endPoint: _requestEmergencyAlertUrl,
            formData: FormData.fromMap(
              dto.toJson(),
            ),
            key: 'image',
            uploadType: UploadType.png,
            unAuthorizedCallBack: () {},
          );
  }

  @override
  FutureDynamicFailure requestPlanning({
    required RequestPlanningDto dto,
  }) {
    log('Request Planning DTO: ${dto.toJson()}');
    return dto.documentUpload == null
        ? getIt<BaseApiRequest>().getResponse(
            endPoint: _requestPlanning,
            apiMethods: ApiMethods.post,
            body: dto.toJson(),
          )
        : getIt<BaseApiRequest>().uploadAnySingleFile(
            endPoint: _requestPlanning,
            file: dto.documentUpload!,
            formData: FormData.fromMap(
              dto.toJson(),
            ),
            key: 'document_upload',
            uploadType: UploadType.png,
            unAuthorizedCallBack: () {},
            loadingIndicatorCallBack: () {},
          );
  }

  @override
  FutureDynamicFailure requestSuggestion({
    required RequestSuggestionDto dto,
  }) {
    return dto.documentUpload == null
        ? getIt<BaseApiRequest>().getResponse(
            endPoint: _requestSuggestion,
            apiMethods: ApiMethods.post,
            body: dto.toJson(),
          )
        : getIt<BaseApiRequest>().uploadAnySingleFile(
            endPoint: _requestSuggestion,
            file: dto.documentUpload!,
            formData: FormData.fromMap(
              dto.toJson(),
            ),
            key: 'document_upload',
            uploadType: UploadType.png,
            unAuthorizedCallBack: () {},
            loadingIndicatorCallBack: () {},
          );
  }

  @override
  FutureDynamicFailure fetchBeneficiaryList() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _emergencyTypeListUrl,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure fetchProgramLevelList() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _programLevelList,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure fetchServiceAreaList() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _serviceAreaList,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure fetchSuggestionTopicList() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _suggestionTopicList,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure fetchPlanningList(
      {required PaginationFilterParamModel? queryParam}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _planningList,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure fetchSuggestionList(
      {required PaginationFilterParamModel? queryParam}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _suggestionList,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure faqList(
      {required PaginationFilterParamModel? queryParam}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _faqList,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure respondPlanning({required RespondPlanningDto dto}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _respondPlanning,
      apiMethods: ApiMethods.post,
      body: dto.toJson(),
    );
  }

  @override
  FutureDynamicFailure respondSuggestion({
    required RespondSuggestionDto dto,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _respondSuggestion,
      apiMethods: ApiMethods.post,
      body: dto.toJson(),
    );
  }

  @override
  FutureDynamicFailure fetchMyEmergencyAlertRequestList() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _emergencyAlertList,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure suggestionProgress({required String suggestionId}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_suggestionProgress/$suggestionId',
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure planningProgress({required String planningId}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_planningProgress/$planningId',
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure respondEmergencyAlert({required EmergecyAlertDto dto}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _respondEmergencyAlert,
      body: dto.toJson(
        isToRespond: true,
      ),
      apiMethods: ApiMethods.post,
    );
  }

  @override
  FutureDynamicFailure alertProgress({required String alertId}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$progressLogEmergencyAlert/$alertId',
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure saveNews({required SaveNewsDao dto}) {
    return dto.image != null || dto.video != null
        ? getIt<BaseApiRequest>().uploadAnySingleFile(
            loadingIndicatorCallBack: () {},
            file: dto.image != null
                ? dto.image ?? dto.video ?? File('')
                : dto.video ?? File(''),
            endPoint: saveNewsApi,
            formData: FormData.fromMap(
              dto.toJson(),
            ),
            key: dto.image != null ? 'image' : 'video',
            uploadType: dto.image != null ? UploadType.png : UploadType.media,
            unAuthorizedCallBack: () {},
          )
        : getIt<BaseApiRequest>().getResponse(
            endPoint: saveNewsApi,
            apiMethods: ApiMethods.post,
            body: dto.toJson(),
          );
  }

  @override
  FutureDynamicFailure fetchEmergencyAlertDetailById({required String? id}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_emergencyAlertList/$id',
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure fetchNewsDetailById({required String? id}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '/articleList/$id',
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure fetchPlanningDetailById({required String? id}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_planningList/$id',
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure fetchSuggestionDetailById({required String? id}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_suggestionList/$id',
      apiMethods: ApiMethods.get,
    );
  }
}
