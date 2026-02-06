import 'package:gas_flutter/feature/weather/domain/streamflow_daily.dart';
import 'package:gas_flutter/feature/weather/domain/streamflow_hourly.dart';

/// Converts UTC time to Nepal local time (+5:45)
DateTime toNepalTime(DateTime utc) {
  return utc.add(const Duration(hours: 5, minutes: 45));
}

/// Parses Streamflow API response into hourly list
List<StreamflowHourly> parseStreamflowFixed(List<String> dates, List values) {
  if (dates.isEmpty || values.isEmpty) return [];

  final startUtc = DateTime.parse(dates.first);
  final List<StreamflowHourly> result = [];

  for (int i = 0; i < values.length; i++) {
    result.add(
      StreamflowHourly(
        time: toNepalTime(startUtc.add(Duration(hours: i))),
        value: (values[i] as num).toDouble(),
      ),
    );
  }

  return result;
}

/// Converts hourly streamflow list into 10-day daily average
List<StreamflowDaily> toDailyStreamflow(List<StreamflowHourly> hourly) {
  final Map<DateTime, List<double>> grouped = {};

  for (final h in hourly) {
    final day = DateTime(h.time.year, h.time.month, h.time.day);
    grouped.putIfAbsent(day, () => []).add(h.value);
  }

  final List<StreamflowDaily> daily = grouped.entries.map((e) {
    final avg = e.value.reduce((a, b) => a + b) / e.value.length;
    return StreamflowDaily(date: e.key, avgValue: avg);
  }).toList();

  // sort by date ascending
  daily.sort((a, b) => a.date.compareTo(b.date));

  // only 10 days
  return daily.take(10).toList();
}
