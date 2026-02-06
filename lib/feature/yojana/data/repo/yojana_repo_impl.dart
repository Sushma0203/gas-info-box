import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/yojana/data/repo/yojana_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

@LazySingleton(as: YojanaRepo)
class YojanaRepoImpl implements YojanaRepo {
  final String _yojanaListUrl = '/yojana-pragati';
  @override
  FutureDynamicFailure fetchYojanaList(
  //   {
  //   required PaginationFilterParamModel queryParam,
  //   String? status,
  // }
  )  {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _yojanaListUrl,
      apiMethods: ApiMethods.get,
      isToCache: true,
      isToRefresh: true,
    );
  }
  
  @override
  FutureDynamicFailure fetchYojanaDetails({required String id}) {
   return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_yojanaListUrl/$id',
      apiMethods: ApiMethods.get,
    );
  }
}


