// import 'dart:convert';
// import 'package:cpnmc/model/history.dart';
// import 'package:http/http.dart' as http;
// import 'package:cpnmc/core/config.dart';
// import 'package:hive/hive.dart';

// Future<List<History>> fetchHistoryHome() async {
//   final box = Hive.box<History>('historyBox');

//   if (box.isNotEmpty) {
//     // Fire update in background
//     fetchAndUpdateHistory(box);
//     return box.values.toList();
//   }

//   return await fetchAndUpdateHistory(box);
// }

// Future<List<History>> fetchAndUpdateHistory(Box<History> box) async {
//   final response = await http.get(
//     Uri.parse("${AppConfig.baseUrl}/news?news_category_id=23"),
//   );

//   if (response.statusCode == 200) {
//     final List<dynamic> data = json.decode(response.body);
//     final items = data.take(4).map((item) => History.fromJson(item)).toList();

//     await box.clear();
//     await box.addAll(items);

//     return items;
//   } else {
//     if (box.isNotEmpty) {
//       return box.values.toList();
//     } else {
//       throw Exception('Failed to update history and no cache');
//     }
//   }
// }
