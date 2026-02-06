import 'package:flutter_bloc/flutter_bloc.dart';
import '../service/hiwat_weather_service.dart';

abstract class WeatherState {}

class WeatherLoading extends WeatherState {}

class WeatherLoaded extends WeatherState {
  final Map<String, dynamic> data;
  final bool isNepali;
  final String currentLocation;

  WeatherLoaded(this.data, this.currentLocation, {this.isNepali = false});
}

class WeatherError extends WeatherState {
  final String message;
  WeatherError(this.message);
}

class WeatherCubit extends Cubit<WeatherState> {
  final HiwatWeatherService service;

  WeatherCubit(this.service) : super(WeatherLoading());

  Future<void> loadWeather({
    required String district,
    required String gapa,
    required DateTime date,
    bool isNepali = false,
  }) async {
    emit(WeatherLoading());

    try {
      final data = await service.fetchWeather(
        district: district,
        gapa: gapa,
        date: date,
      );
      print('hrer load weather ');
      // print(data);
      emit(WeatherLoaded(data, 'Gokarneshwor, Kathmandu', isNepali: isNepali));
    } catch (e) {
      emit(WeatherError(e.toString()));
    }
  }

  Future<void> fetchWeatherByLocation(
      double lat, double lng, String city, String district) async {
    emit(WeatherLoading());
    var currentLocation = "$city, $district";
    try {
      final result = await service.fetchWeatherByLatLng(
        lat: lat,
        lon: lng,
      );
      print('hrer load by location ');
      // print(result);
      emit(WeatherLoaded(result, currentLocation, isNepali: false));
    } catch (e) {
      emit(WeatherError("Weather load failed"));
    }
  }
}
