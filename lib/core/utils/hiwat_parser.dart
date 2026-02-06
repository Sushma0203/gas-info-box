import 'package:gas_flutter/feature/weather/domain/hourly_value.dart';

class HiwatParser {
  static List<HourlyValue> parseHourly(dynamic source) {
    if (source == null || source is! List) return [];

    final result = <HourlyValue>[];

    for (final item in source) {
      if (item is! List || item.length < 2) continue;

      final rawTime = item[0];
      final rawValue = item[1];

      // Parse time
      DateTime? time;
      if (rawTime is String) {
        time = DateTime.tryParse(
          rawTime.replaceAll('/', '-'),
        );
        if (time != null) {
          time = time.add(
            const Duration(hours: 5, minutes: 45), // Nepal time
          );
        }
      }

      // Parse value
      double value = 0.0;
      if (rawValue is num) {
        value = rawValue.toDouble();
      } else if (rawValue is String) {
        value = double.tryParse(rawValue) ?? 0.0;
      }

      if (time != null) {
        result.add(
          HourlyValue(time: time, value: value),
        );
      }
    }

    return result;
  }

  /// helpers
  static List<double> values(List<HourlyValue> list) =>
      list.map((e) => e.value).toList();

  static bool exceeds(List<HourlyValue> list, double limit) =>
      list.any((e) => e.value >= limit);
}
