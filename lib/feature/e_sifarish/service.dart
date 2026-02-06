import 'dart:math';

class LandUnitConversionServices {
  String convertToBighaKathaDhur(double sqft) {
    double dhur = 0;
    int katha = 0;
    int bigha = 0;

    dhur = (sqft / 182.25);

    for (var i = 0; dhur >= 20; i++) {
      dhur = dhur - 20;
      katha += 1;
    }

    for (var i = 0; katha >= 20; i++) {
      katha = katha - 20;
      bigha += 1;
    }

    return '$bigha-$katha-${dhur.truncateToDecimalPlaces(2)}';
  }

  String convertToRopaniAnaDham(double sqft) {
    double dam = 0;
    int paisa = 0;
    int aana = 0;
    int ropani = 0;

    dam = sqft / 21.39;

    for (var i = 0; dam >= 4; i++) {
      dam -= 4;
      paisa += 1;
    }
    for (var i = 0; paisa >= 4; i++) {
      paisa -= 4;
      aana += 1;
    }
    for (var i = 0; aana >= 16; i++) {
      aana -= 16;
      ropani += 1;
    }

    return '$ropani-$aana-$paisa-${dam.truncateToDecimalPlaces(2)}';
  }

  String convertToHectare(double sqft) {
    double hectare = 0;

    hectare = sqft / 107600;

    return '${hectare.truncateToDecimalPlaces(3)}';
  }

  String convertToAcre(double sqft) {
    double acre = 0;

    acre = sqft / 43560;

    return '${acre.truncateToDecimalPlaces(4)}';
  }

  String convertToSqMeter(double sqft) {
    double sqMeter = 0;

    sqMeter = sqft / 10.764;

    return '${sqMeter.truncateToDecimalPlaces(2)}';
  }

  String getLandAreaWithLandMeasuringUnit(
      {int? landMeasuringUnitId, required double sqft}) {
    switch (landMeasuringUnitId) {
      case 1:
        return convertToRopaniAnaDham(sqft);

      case 2:
        return convertToBighaKathaDhur(sqft);

      case 3:
        return convertToHectare(sqft);

      case 4:
        return convertToAcre(sqft);

      case 5:
        return convertToSqMeter(sqft);

      default:
        return sqft.toString();
    }
  }
}

extension TruncateDoubles on double {
  double truncateToDecimalPlaces(int fractionalDigits) =>
      (this * pow(10, fractionalDigits)).truncate() / pow(10, fractionalDigits);
}
