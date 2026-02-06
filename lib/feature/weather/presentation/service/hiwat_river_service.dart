import 'dart:convert';
import 'package:http/http.dart' as http;

class StreamflowService {
  Future<Map<String, dynamic>> fetchStreamflow({
    required int comid,
    required String country,
    required DateTime forecastDate,
  }) async {
    final date =
        '${forecastDate.year}-${forecastDate.month}-${forecastDate.day}';

    final url = Uri.parse(
      'https://tethys.icimod.org/apps/apicenter/hiwatMobileAPI/getHiwatStream/'
      '?comid=$comid&cty=$country&forecastDate=$date',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load streamflow data');
    }

    return jsonDecode(response.body);
  }
}
