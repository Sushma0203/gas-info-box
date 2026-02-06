import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/tourist_place/data/repo/tourist_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

interface class TouristRoute {
  String categories = '/touristSiteCategory';

  // String categories = '/touristSiteByCategory';
  String touristSiteByCategory = '/touristSiteByCategory';
  String touristSiteDetail = '/touristSites';
}

@LazySingleton(as: TouristRepo)
class TouriseRepoImpl implements TouristRepo {
  TouristRoute get routes => TouristRoute();
  @override
  FutureDynamicFailure fetchCategories() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: routes.categories,
      apiMethods: ApiMethods.get,
      isToCache: true,
      isToRefresh: true,
    );
  }

  @override
  FutureDynamicFailure fetchTouristByCategories({required int categoryId}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '${routes.touristSiteByCategory}/$categoryId',
      apiMethods: ApiMethods.get,
      isToCache: true,
      isToRefresh: true,
    );
  }

  @override
  FutureDynamicFailure fetchTouristPlaceDetails({required String touristId}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '${routes.touristSiteDetail}/$touristId',
      apiMethods: ApiMethods.get,
    );
  }
}
