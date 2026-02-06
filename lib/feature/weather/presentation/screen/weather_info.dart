import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/utils/hiwat_parser.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/weather/domain/hourly_value.dart';
import 'package:geocoding/geocoding.dart';
import 'package:intl/intl.dart';
import 'package:geolocator/geolocator.dart';

import '../cubit/weather_cubit.dart';

class WeatherTheme {
  static const primary = Color(0xFF2F80ED);
  static const card = Colors.white;
  static const textMain = Color(0xFF1F2937);
  static const textSoft = Color(0xFF6B7280);
  static const border = Color(0xFFE5E7EB);
  static const bg = Color(0xFFF5F7FA);
}

class WeatherBroadcastScreen extends StatefulWidget {
  const WeatherBroadcastScreen({super.key});

  @override
  State<WeatherBroadcastScreen> createState() => _WeatherBroadcastScreenState();
}

class _WeatherBroadcastScreenState extends State<WeatherBroadcastScreen> {
  WeatherInfoType _selectedType = WeatherInfoType.tempmean;

  void _onInfoTap(WeatherInfoType type) {
    setState(() => _selectedType = type);
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherCubit, WeatherState>(
      builder: (context, state) {
        if (state is WeatherLoading) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }

        if (state is WeatherError) {
          return Scaffold(body: Center(child: Text(state.message)));
        }

        if (state is! WeatherLoaded) return const SizedBox();

        final data = state.data;

        final rain = HiwatParser.parseHourly(data['rain']);
        final wind = HiwatParser.parseHourly(data['wind']);
        final temp = HiwatParser.parseHourly(data['tmp_mean']);
        final lightning = HiwatParser.parseHourly(data['lightning']);
        final hail = HiwatParser.parseHourly(data['hail']);

        final currentTemp = temp.isNotEmpty ? temp.first.value.toDouble() : 0.0;

        final minTemp = temp.isNotEmpty
            ? temp.map((e) => e.value).reduce((a, b) => a < b ? a : b)
            : 0.0;

        final maxTemp = temp.isNotEmpty
            ? temp.map((e) => e.value).reduce((a, b) => a > b ? a : b)
            : 0.0;

        final dateText = temp.isNotEmpty
            ? DateFormat('EEEE, MMM d').format(temp.first.time)
            : '';

        return Scaffold(
          backgroundColor: WeatherTheme.bg,
          appBar: AppbarWidget(title: 'Weather Broadcast'),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _topSummary(currentTemp, minTemp, maxTemp, dateText),
              const SizedBox(height: 16),
              _dataCard(_selectedType, rain, wind, lightning, hail, temp),
              const SizedBox(height: 16),
              _infoGrid(rain, wind, lightning, temp, hail),
            ],
          ),
        );
      },
    );
  }

  // ---------------- TOP SUMMARY ----------------

  Widget _topSummary(double current, double min, double max, String date) {
    return Card(
      elevation: 0,
      color: WeatherTheme.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: WeatherTheme.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text('${current.toStringAsFixed(0)}°',
                style: const TextStyle(
                    fontSize: 64,
                    fontWeight: FontWeight.w600,
                    color: WeatherTheme.textMain)),
            const SizedBox(height: 6),
            Text('H:${max.toStringAsFixed(0)}°  L:${min.toStringAsFixed(0)}°',
                style: const TextStyle(color: WeatherTheme.textSoft)),
            const SizedBox(height: 6),
            Text(date, style: const TextStyle(color: WeatherTheme.textSoft)),
          ],
        ),
      ),
    );
  }

  // ---------------- DATA CARD ----------------

  Widget _dataCard(WeatherInfoType type, List rain, List wind, List lightning,
      List hail, List temp) {
    String title;
    List data;

    switch (type) {
      case WeatherInfoType.wind:
        title = "Wind";
        data = wind;
        break;
      case WeatherInfoType.rain:
        title = "Rain";
        data = rain;
        break;
      case WeatherInfoType.lightning:
        title = "Lightning";
        data = lightning;
        break;
      case WeatherInfoType.hail:
        title = "Hail";
        data = hail;
        break;
      default:
        title = "Temperature";
        data = temp;
    }

    return Card(
      elevation: 0,
      color: WeatherTheme.card,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: WeatherTheme.border)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, color: WeatherTheme.textMain)),
            const SizedBox(height: 12),
            SizedBox(
              height: 50,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: data.length.clamp(0, 8),
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemBuilder: (_, i) => Column(
                  children: [
                    Text(DateFormat('ha').format(data[i].time),
                        style: const TextStyle(
                            fontSize: 11, color: WeatherTheme.textSoft)),
                    const SizedBox(height: 4),
                    Text(data[i].value.toStringAsFixed(0),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: WeatherTheme.textMain)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- INFO GRID ----------------

  Widget _infoGrid(List rain, List wind, List lightning, List temp, List hail) {
    return Row(
      children: [
        _infoCard("Rain", Icons.water_drop, rain),
        _infoCard("Wind", Icons.air, wind),
        _infoCard("Temp", Icons.thermostat, temp),
      ],
    );
  }

  Widget _infoCard(String title, IconData icon, List data) {
    final value = data.isNotEmpty ? data.first.value.toStringAsFixed(0) : '0';

    return Expanded(
      child: Card(
        elevation: 0,
        color: WeatherTheme.card,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: WeatherTheme.border)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 18),
          child: Column(
            children: [
              Icon(icon, color: WeatherTheme.primary),
              const SizedBox(height: 6),
              Text(title, style: const TextStyle(color: WeatherTheme.textSoft)),
              const SizedBox(height: 4),
              Text(value,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: WeatherTheme.textMain)),
            ],
          ),
        ),
      ),
    );
  }
}

enum WeatherInfoType {
  tempmean,
  rain,
  wind,
  lightning,
  hail,
}

class DailyForecast {
  final DateTime date;
  final double value;

  DailyForecast({
    required this.date,
    required this.value,
  });
}

List<DailyForecast> toDaily(List<HourlyValue> hourly) {
  final Map<DateTime, List<double>> grouped = {};

  for (final item in hourly) {
    final day = DateTime(item.time.year, item.time.month, item.time.day);
    grouped.putIfAbsent(day, () => []);
    grouped[day]!.add(item.value);
  }

  return grouped.entries
      .map(
        (e) => DailyForecast(
          date: e.key,
          value: e.value.reduce((a, b) => a + b) / e.value.length,
        ),
      )
      .toList()
      .take(7)
      .toList();
}

// class WeatherBroadcastScreen extends StatefulWidget {
//   const WeatherBroadcastScreen({super.key});

//   @override
//   State<WeatherBroadcastScreen> createState() => _WeatherBroadcastScreenState();
// }

// class _WeatherBroadcastScreenState extends State<WeatherBroadcastScreen> {
//   WeatherInfoType _selectedType = WeatherInfoType.tempmean;

//   void _onInfoTap(WeatherInfoType type) {
//     setState(() => _selectedType = type);
//   }

//   Future<void> _detectLocationAndLoadWeather() async {
//     try {
//       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       if (!serviceEnabled) {
//         _showMsg("Location services are OFF");
//         return;
//       }

//       LocationPermission permission = await Geolocator.checkPermission();

//       if (permission == LocationPermission.denied) {
//         permission = await Geolocator.requestPermission();
//         if (permission == LocationPermission.denied) {
//           _showMsg("Location permission denied");
//           return;
//         }
//       }

//       if (permission == LocationPermission.deniedForever) {
//         _showMsg("Enable location from settings");
//         return;
//       }

//       /// 🧭 GET POSITION
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );

//       final lat = position.latitude;
//       final lng = position.longitude;

//       debugPrint("LAT: $lat, LNG: $lng ,Pos : $position");

//       /// 🌍 REVERSE GEOCODING
//       List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
//       Placemark place = placemarks.first;

//       String district = place.subAdministrativeArea ?? '';
//       String city = place.locality ?? place.subLocality ?? '';
//       String fullAddress =
//           "${place.name}, ${place.locality}, ${place.administrativeArea}";

//       debugPrint("City: $city");
//       debugPrint("District: $district");
//       debugPrint("Address: $fullAddress");

//       /// 🔥 CALL BLOC
//       context
//           .read<WeatherCubit>()
//           .fetchWeatherByLocation(lat, lng, city, district);
//     } catch (e) {
//       _showMsg("Failed to get location");
//     }
//   }

//   void _showMsg(String msg) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<WeatherCubit, WeatherState>(
//       builder: (context, state) {
//         if (state is WeatherLoading) {
//           return const Scaffold(
//             body: Center(child: CircularProgressIndicator()),
//           );
//         }

//         if (state is WeatherError) {
//           return Scaffold(
//             body: Center(child: Text(state.message)),
//           );
//         }

//         if (state is! WeatherLoaded) {
//           return const SizedBox();
//         }

//         final data = state.data;

//         /// -------- HIWAT PARSING (SAFE) ----------
//         final lightningHourly = HiwatParser.parseHourly(
//           data['lightning']?['mean'] ?? data['lightning']?['value'],
//         );

//         final rainHourly = HiwatParser.parseHourly(
//           data['rain']?['mean'] ?? data['rain']?['value'],
//         );

//         final windHourly = HiwatParser.parseHourly(
//           data['wind']?['mean'] ?? data['wind']?['value'],
//         );

//         final tempHourly = HiwatParser.parseHourly(
//           data['tmp_mean']?['mean'] ?? data['tmp_mean']?['value'],
//         );
//         final hailHourly = HiwatParser.parseHourly(
//           data['hail']?['mean'] ?? data['hail']?['value'],
//         );
//         // 2️⃣ STEP 4 — Decide daily forecast BASED ON SELECTED TYPE
//         List<DailyForecast> dailyForecast;

//         switch (_selectedType) {
//           case WeatherInfoType.wind:
//             dailyForecast = toDaily(windHourly);
//             break;

//           case WeatherInfoType.lightning:
//             dailyForecast = toDaily(lightningHourly);
//             break;

//           case WeatherInfoType.tempmean:
//             dailyForecast = toDaily(tempHourly);
//             break;

//           case WeatherInfoType.hail:
//             dailyForecast = toDaily(hailHourly);
//             break;
//           case WeatherInfoType.rain:
//             dailyForecast = toDaily(rainHourly);
//             break;

//           default: // temp
//             dailyForecast = toDaily(tempHourly);
//         }

//         // final hasHeavyRain = HiwatParser.exceeds(rainHourly, 20);
//         // final hasStrongWind = HiwatParser.exceeds(windHourly, 10);

//         /// Coordinates
//         // final coordinates = (data['cen']?['coordinates'] as List?) ?? [];
//         // final lng = coordinates.isNotEmpty ? coordinates[0] : '-';
//         // final lat = coordinates.length > 1 ? coordinates[1] : '-';

//         /// Current temperature
//         final double currentTemp =
//             tempHourly.isNotEmpty ? tempHourly.first.value.toDouble() : 0.0;

//         final minTempHourly = HiwatParser.parseHourly(
//             data['tmp_min']?['mean'] ?? data['tmp_min']?['value']);

//         final maxTempHourly = HiwatParser.parseHourly(
//             data['tmp_max']?['mean'] ?? data['tmp_max']?['value']);

//         final minTemp = minTempHourly.isNotEmpty
//             ? minTempHourly.map((e) => e.value).reduce((a, b) => a < b ? a : b)
//             : 0.0;

//         final maxTemp = maxTempHourly.isNotEmpty
//             ? maxTempHourly.map((e) => e.value).reduce((a, b) => a > b ? a : b)
//             : 0.0;

//         final forecastDate = tempHourly.isNotEmpty
//             ? DateFormat('EEEE, MMM d').format(tempHourly.first.time)
//             : '';
//         final dateText = state.isNepali
//             ? DateFormat('yyyy MMM d').format(tempHourly.first.time)
//             : forecastDate;
//         final currentLocationText =
//             state.currentLocation ?? 'Gokarneshwor, Kathmandu';
//         return Scaffold(
//           backgroundColor: getColorByTheme(
//               context: context, colorClass: AppColors.whiteColor),
//           appBar: AppbarWidget(
//             title: isEnglish ? 'Weather Broadcast' : 'मौसम पूर्वानुमान',
//             backgroundColor: Colors.transparent,
//             elevation: 0,
//           ),
//           // floatingActionButton: FloatingActionButton(
//           //   onPressed: _detectLocationAndLoadWeather,
//           //   backgroundColor: Colors.white,
//           //   child: const Icon(
//           //     Icons.my_location,
//           //     color: Colors.blue,
//           //   ),
//           // ),
//           // floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
//           floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
//           floatingActionButton: const DraggableFabStack(),

//           body: Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   Color.fromARGB(255, 9, 235, 179),
//                   Color(0xff4FC3F7),
//                 ],
//               ),
//             ),
//             child: ListView(
//               padding: const EdgeInsets.all(16),
//               children: [
//                 _topSummary(
//                   context,
//                   currentTemp,
//                   minTemp,
//                   maxTemp,
//                   dateText,
//                   currentLocationText,
//                 ),
//                 const SizedBox(height: 16),
//                 _RainfallCard(
//                   type: _selectedType,
//                   rain: rainHourly,
//                   wind: windHourly,
//                   lightning: lightningHourly,
//                   tempmean: tempHourly,
//                   hail: hailHourly,
//                 ),
//                 const SizedBox(height: 16),
//                 // _InfoGrid(
//                 //   selected: _selectedType,
//                 //   wind: windHourly.isNotEmpty ? windHourly.first.value : 0,
//                 //   onTap: _onInfoTap,
//                 // ),
//                 _InfoGrid(
//                   selected: _selectedType,
//                   rain: rainHourly,
//                   wind: windHourly,
//                   lightning: lightningHourly,
//                   tempmean: tempHourly,
//                   hail: hailHourly,
//                   onTap: _onInfoTap,
//                 ),

//                 const SizedBox(height: 16),

//                 _SevenDayForecast(
//                   type: _selectedType,
//                   data: dailyForecast,
//                 ),
//                 // _rainfallCard(rainHourly),
//                 // const SizedBox(height: 16),
//                 // _infoGrid(
//                 //   lightning: 0,
//                 //   wind: windHourly.isNotEmpty ? windHourly.first.value : 0,
//                 //   hail: 0,
//                 // ),
//               ],
//             ),
//           ),
//         );

//         // return Scaffold(
//         //   // backgroundColor: const Color(0xff0B5ED7),
//         //   appBar: AppbarWidget(
//         //     title: isEnglish ? 'Weather Broadcast' : 'मौसम पूर्वानुमान',
//         //   ),
//         //   body: ListView(
//         //     padding: const EdgeInsets.all(16),
//         //     children: [
//         //       _locationCard(lat, lng),
//         //       const SizedBox(height: 16),

//         //       /// CURRENT TEMP
//         //       Center(
//         //         child: Column(
//         //           children: [
//         //             Text(
//         //               '${currentTemp.toStringAsFixed(1)}°C',
//         //               style: const TextStyle(
//         //                 fontSize: 64,
//         //                 fontWeight: FontWeight.bold,
//         //                 color: Colors.white,
//         //               ),
//         //             ),
//         //             const SizedBox(height: 4),
//         //             Text(
//         //               dateText,
//         //               style: const TextStyle(
//         //                 color: Colors.white70,
//         //                 fontSize: 16,
//         //               ),
//         //             ),
//         //             const SizedBox(height: 6),
//         //             Row(
//         //               mainAxisAlignment: MainAxisAlignment.center,
//         //               children: [
//         //                 Text(
//         //                   '⬇ ${minTemp.toStringAsFixed(1)}°C',
//         //                   style: const TextStyle(color: Colors.white),
//         //                 ),
//         //                 const SizedBox(width: 16),
//         //                 Text(
//         //                   '⬆ ${maxTemp.toStringAsFixed(1)}°C',
//         //                   style: const TextStyle(color: Colors.white),
//         //                 ),
//         //               ],
//         //             ),
//         //           ],
//         //         ),
//         //       ),

//         //       const SizedBox(height: 8),

//         //       /// ALERTS
//         //       Wrap(
//         //         spacing: 8,
//         //         children: [
//         //           if (hasHeavyRain)
//         //             _alertChip(
//         //               state.isNepali ? 'भीषण वर्षा' : 'Heavy Rain',
//         //               Icons.water_drop,
//         //             ),
//         //           if (hasStrongWind)
//         //             _alertChip(
//         //               state.isNepali ? 'तीव्र हावा' : 'Strong Wind',
//         //               Icons.air,
//         //             ),
//         //         ],
//         //       ),

//         //       const SizedBox(height: 24),

//         //       /// CHARTS
//         //       _chartSection(
//         //         state.isNepali ? 'वर्षा (मिमी)' : 'Rain (mm)',
//         //         rainHourly,
//         //         Colors.lightBlueAccent,
//         //       ),
//         //       _chartSection(
//         //         state.isNepali ? 'हावा (m/s)' : 'Wind (m/s)',
//         //         windHourly,
//         //         Colors.white,
//         //       ),
//         //       _chartSection(
//         //         state.isNepali ? 'तापक्रम (°C)' : 'Temperature (°C)',
//         //         tempHourly,
//         //         Colors.orangeAccent,
//         //       ),
//         //     ],
//         //   ),
//         // );
//       },
//     );
//   }

//   // ---------------- UI COMPONENTS ----------------
//   Widget _topSummary(
//     BuildContext context,
//     double current,
//     double min,
//     double max,
//     String date,
//     String currentLocation,
//   ) {
//     return Column(
//       children: [
//         Text(
//           currentLocation ?? 'Gokarneshwor, Kathmandu',
//           style: const TextStyle(color: Colors.white, fontSize: 20),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           '${current.toStringAsFixed(0)}°C',
//           style: const TextStyle(
//             fontSize: 64,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         Text(
//           'Min:${min.toStringAsFixed(0)}°  Max:${max.toStringAsFixed(0)}°',
//           style: const TextStyle(color: Colors.white70),
//         ),
//         const SizedBox(height: 6),
//         Text(
//           date,
//           style: const TextStyle(color: Colors.white70),
//         ),
//       ],
//     );
//   }

//   Widget _rainfallCard(List<HourlyValue> rain) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Rainfall',
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             const Row(
//               children: [
//                 Icon(Icons.cloud, color: Colors.blue),
//                 SizedBox(width: 8),
//                 Text('No rain'),
//               ],
//             ),
//             const SizedBox(height: 12),
//             SizedBox(
//               height: 50,
//               child: ListView.separated(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: rain.length.clamp(0, 8),
//                 separatorBuilder: (_, __) => const SizedBox(width: 16),
//                 itemBuilder: (context, index) {
//                   return Column(
//                     children: [
//                       Text(
//                         DateFormat('ha').format(rain[index].time),
//                         style: const TextStyle(fontSize: 12),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         rain[index].value.toStringAsFixed(0),
//                         style: const TextStyle(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _InfoGrid({
//     required WeatherInfoType selected,
//     required List<HourlyValue> rain,
//     required List<HourlyValue> wind,
//     required List<HourlyValue> lightning,
//     required List<HourlyValue> tempmean,
//     required List<HourlyValue> hail,
//     required Function(WeatherInfoType) onTap,
//   }) {
//     return Row(
//       children: [
//         _InfoCard(
//           title: 'Rain',
//           icon: Icons.water_drop,
//           value: rain.isNotEmpty
//               ? '${rain.first.value.toStringAsFixed(0)} mm'
//               : '0 mm',
//           active: selected == WeatherInfoType.rain,
//           onTap: () => onTap(WeatherInfoType.rain),
//         ),
//         _InfoCard(
//           title: 'Wind',
//           icon: Icons.air,
//           value: wind.isNotEmpty
//               ? '${wind.first.value.toStringAsFixed(0)} km/h'
//               : '0 km/h',
//           active: selected == WeatherInfoType.wind,
//           onTap: () => onTap(WeatherInfoType.wind),
//         ),
//         _InfoCard(
//           title: 'Lightning',
//           icon: Icons.flash_on,
//           value: lightning.isNotEmpty
//               ? '${lightning.first.value.toStringAsFixed(0)} %'
//               : '0 %',
//           active: selected == WeatherInfoType.lightning,
//           onTap: () => onTap(WeatherInfoType.lightning),
//         ),
//         _InfoCard(
//           title: 'Temperature',
//           icon: Icons.thermostat,
//           value: tempmean.isNotEmpty
//               ? '${tempmean.first.value.toStringAsFixed(0)} °C'
//               : '0 °C',
//           active: selected == WeatherInfoType.tempmean,
//           onTap: () => onTap(WeatherInfoType.tempmean),
//         ),
//         // _InfoCard(
//         //   title: 'Hail',
//         //   icon: Icons.grain,
//         //   value: hail.isNotEmpty
//         //       ? '${hail.first.value.toStringAsFixed(0)} mm'
//         //       : '0 mm',
//         //   active: selected == WeatherInfoType.hail,
//         //   onTap: () => onTap(WeatherInfoType.hail),
//         // ),
//       ].map((e) => Expanded(child: e)).toList(),
//     );
//   }

//   Widget _infoGrid({
//     required double lightning,
//     required double wind,
//     required double hail,
//   }) {
//     return Row(
//       children: [
//         _infoCard(
//           title: 'Lightning',
//           icon: Icons.flash_on,
//           value: '$lightning%',
//         ),
//         _infoCard(
//           title: 'Wind',
//           icon: Icons.air,
//           value: '${wind.toStringAsFixed(0)}%',
//         ),
//         _infoCard(
//           title: 'Hail',
//           icon: Icons.grain,
//           value: '$hail%',
//         ),
//       ],
//     );
//   }

//   Widget _infoCard({
//     required String title,
//     required IconData icon,
//     required String value,
//   }) {
//     return Expanded(
//       child: Card(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 16),
//           child: Column(
//             children: [
//               Icon(icon, size: 28, color: Colors.blue),
//               const SizedBox(height: 8),
//               Text(title),
//               const SizedBox(height: 4),
//               Text(
//                 value,
//                 style: const TextStyle(fontWeight: FontWeight.bold),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _locationCard(dynamic lat, dynamic lng) {
//     return Card(
//       child: ListTile(
//         leading: const Icon(Icons.location_on, color: Colors.green),
//         title: const Text('Gokarneshwor, Kathmandu'),
//         subtitle: Text('Lat $lat | Lng $lng'),
//       ),
//     );
//   }

//   Widget _alertChip(String text, IconData icon) {
//     return Chip(
//       avatar: Icon(icon, size: 16, color: Colors.red),
//       label: Text(text),
//       backgroundColor: Colors.red.withOpacity(0.1),
//       labelStyle: const TextStyle(color: Colors.red),
//     );
//   }

//   Widget _chartSection(
//     String title,
//     List<HourlyValue> values,
//     Color color,
//   ) {
//     if (values.isEmpty) return const SizedBox();

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 8),
//         SizedBox(
//           height: 180,
//           child: LineChart(
//             LineChartData(
//               gridData: FlGridData(show: false),
//               borderData: FlBorderData(show: false),
//               titlesData: FlTitlesData(
//                 bottomTitles: AxisTitles(
//                   sideTitles: SideTitles(
//                     showTitles: true,
//                     interval: 6,
//                     getTitlesWidget: (value, _) {
//                       final index = value.toInt();
//                       if (index >= values.length) {
//                         return const SizedBox();
//                       }
//                       final time = DateFormat('ha').format(values[index].time);
//                       return Text(
//                         time,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 10,
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 leftTitles:
//                     AxisTitles(sideTitles: SideTitles(showTitles: false)),
//                 rightTitles:
//                     AxisTitles(sideTitles: SideTitles(showTitles: false)),
//                 topTitles:
//                     AxisTitles(sideTitles: SideTitles(showTitles: false)),
//               ),
//               lineBarsData: [
//                 LineChartBarData(
//                   isCurved: true,
//                   barWidth: 3,
//                   color: color,
//                   dotData: FlDotData(show: false),
//                   spots: values
//                       .asMap()
//                       .entries
//                       .map(
//                         (e) => FlSpot(
//                           e.key.toDouble(),
//                           e.value.value,
//                         ),
//                       )
//                       .toList(),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         const SizedBox(height: 24),
//       ],
//     );
//   }
// }

class DraggableFabStack extends StatefulWidget {
  const DraggableFabStack({super.key});

  @override
  State<DraggableFabStack> createState() => _DraggableFabStackState();
}

class _DraggableFabStackState extends State<DraggableFabStack> {
  double topPosition = 400; // initial vertical position

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        Positioned(
          right: 16,
          top: topPosition,
          child: GestureDetector(
            onVerticalDragUpdate: (details) {
              setState(() {
                topPosition += details.delta.dy;

                // keep inside screen
                if (topPosition < 100) topPosition = 100;
                if (topPosition > screenHeight - 200) {
                  topPosition = screenHeight - 200;
                }
              });
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🌊 STREAMFLOW BUTTON
                FloatingActionButton(
                  heroTag: "streamflowBtn",
                  onPressed: () {
                    Navigator.pushNamed(context, RouteName.streamflowScreen);
                  },
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.water, color: Colors.blue),
                ),

                const SizedBox(height: 12),

                // 📍 MY LOCATION WEATHER BUTTON
                FloatingActionButton(
                  heroTag: "weatherBtn",
                  onPressed: _detectLocationAndLoadWeather,
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.my_location, color: Colors.blue),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _detectLocationAndLoadWeather() {
    // Call your existing weather method here
  }
}

class _RainfallCard extends StatelessWidget {
  final WeatherInfoType type;
  final List<HourlyValue> rain;
  final List<HourlyValue> wind;
  final List<HourlyValue> hail;
  final List<HourlyValue> lightning;
  final List<HourlyValue> tempmean;

  const _RainfallCard({
    required this.type,
    required this.rain,
    required this.wind,
    required this.lightning,
    required this.hail,
    required this.tempmean,
  });

  @override
  Widget build(BuildContext context) {
    String title;
    List<HourlyValue> data;

    switch (type) {
      case WeatherInfoType.wind:
        title = 'Wind Speed';
        data = wind;
        break;

      case WeatherInfoType.lightning:
        title = 'Lightning';
        data = lightning;
        break;

      case WeatherInfoType.hail:
        title = 'Hail';
        data = hail;
        break;

      case WeatherInfoType.rain:
        title = 'Rainfall';
        data = rain;
        break;

      case WeatherInfoType.tempmean:
        title = 'Temp';
        data = tempmean;
        break;

      default:
        title = 'Temp';
        data = tempmean;
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (data.isEmpty)
              const Text('No data available')
            else
              SizedBox(
                height: 50,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: data.length.clamp(0, 8),
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (_, index) {
                    final item = data[index];
                    return Column(
                      children: [
                        Text(DateFormat('ha').format(item.time),
                            style: const TextStyle(fontSize: 12)),
                        const SizedBox(height: 4),
                        Text(
                          item.value.toStringAsFixed(0),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _InfoGrid extends StatelessWidget {
  final WeatherInfoType selected;
  final double wind;
  final Function(WeatherInfoType) onTap;

  const _InfoGrid({
    required this.selected,
    required this.wind,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final List<Widget> cards = [];

    if (selected != WeatherInfoType.rain) {
      cards.add(
        _InfoCard(
          title: 'Rain',
          icon: Icons.water_drop,
          value: '${wind.toStringAsFixed(0)}  %',
          active: false,
          onTap: () => onTap(WeatherInfoType.rain),
        ),
      );
    }

    if (selected != WeatherInfoType.wind) {
      cards.add(
        _InfoCard(
          title: 'Wind',
          icon: Icons.air,
          value: '${wind.toStringAsFixed(0)} km/h',
          active: false,
          onTap: () => onTap(WeatherInfoType.wind),
        ),
      );
    }

    if (selected != WeatherInfoType.lightning) {
      cards.add(
        _InfoCard(
          title: 'Lightning',
          icon: Icons.flash_on,
          value: '${wind.toStringAsFixed(0)}  %',
          active: false,
          onTap: () => onTap(WeatherInfoType.lightning),
        ),
      );
    }
    if (selected != WeatherInfoType.tempmean) {
      cards.add(
        _InfoCard(
          title: 'Temperature',
          icon: Icons.flash_on,
          value: '${wind.toStringAsFixed(0)} °C',
          active: false,
          onTap: () => onTap(WeatherInfoType.tempmean),
        ),
      );
    }
    if (selected != WeatherInfoType.hail) {
      cards.add(
        _InfoCard(
          title: 'Hail',
          icon: Icons.flash_on,
          value: '${wind.toStringAsFixed(0)}',
          active: false,
          onTap: () => onTap(WeatherInfoType.hail),
        ),
      );
    }
    return Row(
      children: cards.map((e) => Expanded(child: e)).toList(),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String value;
  final bool active;
  final VoidCallback onTap;

  const _InfoCard({
    required this.title,
    required this.icon,
    required this.value,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap, // ✅ enable tap
        borderRadius: BorderRadius.circular(16),
        child: Card(
          color: active ? Colors.blue.shade50 : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              children: [
                Icon(
                  icon,
                  size: 28,
                  color: active ? Colors.blue : Colors.grey,
                ),
                const SizedBox(height: 8),
                Text(title),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SevenDayForecast extends StatelessWidget {
  final WeatherInfoType type;
  final List<DailyForecast> data;

  const _SevenDayForecast({
    required this.type,
    required this.data,
  });

  String get title {
    switch (type) {
      case WeatherInfoType.wind:
        return '7-Day Wind Forecast';
      case WeatherInfoType.lightning:
        return '7-Day Lightning Forecast';
      case WeatherInfoType.tempmean:
        return '7-Day Temp Forecast';
      case WeatherInfoType.rain:
        return '7-Day Rain Forecast';
      case WeatherInfoType.hail:
        return '7-Day Hail Forecast';
      default:
        return '7-Day Temp Forecast';
    }
  }

  String get unit {
    switch (type) {
      case WeatherInfoType.wind:
        return 'km/h';
      case WeatherInfoType.rain:
        return 'mm';
      case WeatherInfoType.lightning:
        return '%';
      case WeatherInfoType.tempmean:
        return '°C';
      case WeatherInfoType.hail:
        return 'mm';
      default:
        return '%';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return Card(
        child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text('$title data not available')),
      );
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...data.map(
              (item) => Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(DateFormat('EEE, MMM d').format(item.date)),
                    Text('${item.value.toStringAsFixed(1)} $unit',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
