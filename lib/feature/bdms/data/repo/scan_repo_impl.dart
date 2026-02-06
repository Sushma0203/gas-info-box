import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/bdms/data/repo/scan_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

@LazySingleton(as: ScanRepo)
class ScanRepoImpl implements ScanRepo {
  final String _scanListUrl = '/applicant-scanFile-list';
  @override
  FutureDynamicFailure fetchScanList(
  //   {
  //   required PaginationFilterParamModel queryParam,
  //   String? status,
  // }
  )  {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _scanListUrl,
      apiMethods: ApiMethods.get,
      isToCache: true,
      isToRefresh: true,
    );
  }
  
  @override
  FutureDynamicFailure fetchScanDetails({required String id}) {
   return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_scanListUrl/$id',
      apiMethods: ApiMethods.get,
    );
  }
}


