import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class HiwatWeatherService {
  static const String _baseUrl =
      'https://tethys.icimod.org/apps/apicenter/hiwatMobileAPI/getHiwatWeather';
  static const String _baseUrlpt =
      'https://tethys.icimod.org/apps/apicenter/hiwatMobileAPI/getHiwatWeatherpt';
  // final Dio dio;

  // HiwatWeatherService(this.dio);
  Future<Map<String, dynamic>> fetchWeather({
    required String district,
    required String gapa,
    required DateTime date,
  }) async {
    final dTime = '${date.year}-${date.month}-${date.day}';

    final uri = Uri.parse(
      '$_baseUrl?district=$district&gapa=$gapa&dTime=$dTime',
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load weather data');
    }
  }

  /// 🆕 NEW METHOD — by GPS location
  Future<Map<String, dynamic>> fetchWeatherByLatLng({
    required double lat,
    required double lon,
  }) async {
    final today = DateFormat('yyyy-M-d').format(DateTime.now());
    final uri = Uri.parse(
      '$_baseUrlpt?dTime=$today&lat=$lat&lon=$lon',
    );
    final response = await http.get(uri);
    print(uri);
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}
