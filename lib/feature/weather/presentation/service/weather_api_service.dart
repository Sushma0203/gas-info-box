import 'package:dio/dio.dart';
import 'package:intl/intl.dart';

class WeatherApiService {
  final Dio dio;

  WeatherApiService(this.dio);

  Future<Map<String, dynamic>> getWeatherByLatLng({
    required double lat,
    required double lon,
  }) async {
    final today = DateFormat('yyyy-M-d').format(DateTime.now());

    final response = await dio.get(
      "https://tethys.icimod.org/apps/apicenter/hiwatMobileAPI/getHiwatWeatherpt/",
      queryParameters: {
        // "gapa": "Gokarneshwor", // you can make dynamic later
        // "district": "KATHMANDU", // same
        "dTime": today,
        "lat": lat,
        "lon": lon,
      },
    );

    return response.data;
  }
}
