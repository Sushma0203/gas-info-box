import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dto/emergecy_alert_dto.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/save_news_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/request_planning_dto.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/request_suggestion_dto.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/respond_planning_dto.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/respond_suggestion_dto.dart';

abstract class InfoBoxRepo {
  FutureDynamicFailure fetchPalikaInfo();

  FutureDynamicFailure fetchRepresentatives({
    required PaginationFilterParamModel queryParam,
  });
  FutureDynamicFailure fetchRepresentativesDetails({
    required String id,
  });

  FutureDynamicFailure fetchEmployee({
    required PaginationFilterParamModel queryParam,
  });
  FutureDynamicFailure fetchEmployeesDetails({
    required String id,
  });

  FutureDynamicFailure fetchEmergencyAlertList();
  FutureDynamicFailure fetchMyEmergencyAlertRequestList();

  FutureDynamicFailure requestEmergencyAlert({
    required EmergecyAlertDto dto,
  });

  FutureDynamicFailure requestPlanning({
    required RequestPlanningDto dto,
  });

  FutureDynamicFailure requestSuggestion({
    required RequestSuggestionDto dto,
  });

  FutureDynamicFailure respondSuggestion({
    required RespondSuggestionDto dto,
  });
  FutureDynamicFailure suggestionProgress({
    required String suggestionId,
  });
  FutureDynamicFailure respondPlanning({
    required RespondPlanningDto dto,
  });
  FutureDynamicFailure respondEmergencyAlert({required EmergecyAlertDto dto});
  FutureDynamicFailure planningProgress({
    required String planningId,
  });
  FutureDynamicFailure alertProgress({
    required String alertId,
  });
  // suggestion topic list
  FutureDynamicFailure fetchSuggestionTopicList();
  FutureDynamicFailure fetchServiceAreaList();
  FutureDynamicFailure fetchProgramLevelList();
  FutureDynamicFailure fetchBeneficiaryList();
  FutureDynamicFailure fetchPlanningList({
    required PaginationFilterParamModel? queryParam,
  });
  FutureDynamicFailure fetchSuggestionList({
    required PaginationFilterParamModel? queryParam,
  });

  FutureDynamicFailure faqList({
    required PaginationFilterParamModel? queryParam,
  });
  FutureDynamicFailure saveNews({
    required SaveNewsDao dto,
  });

  FutureDynamicFailure fetchNewsDetailById({
    required String? id,
  });

  FutureDynamicFailure fetchSuggestionDetailById({
    required String? id,
  });
  FutureDynamicFailure fetchPlanningDetailById({
    required String? id,
  });

  FutureDynamicFailure fetchEmergencyAlertDetailById({
    required String? id,
  });
}
