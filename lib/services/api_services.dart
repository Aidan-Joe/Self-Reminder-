import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/prayer_model.dart';

class ApiService {
  static const String baseUrl = "https://equran.id/api/v2/shalat";

  static Future<List<Prayer>> getPrayerTimes() async {
    final res = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "provinsi": "Jawa Barat",
        "kabkota": "Kota Bogor"
      }),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);

      List listData = data['data']['jadwal'];

      return listData.map((e) => Prayer.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil data: ${res.statusCode}");
    }
  }
}