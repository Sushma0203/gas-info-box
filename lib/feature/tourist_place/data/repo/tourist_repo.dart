import 'package:gas_flutter/core/type_def/app_type_def.dart';

abstract class TouristRepo {
  FutureDynamicFailure fetchCategories();

  FutureDynamicFailure fetchTouristByCategories({
    required int categoryId,
  });

  FutureDynamicFailure fetchTouristPlaceDetails({
    required String touristId,
  });
}
