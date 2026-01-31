import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/prayer_times_model.dart';

class PrayerTimeService {
  static const String _baseUrl = 'https://api.aladhan.com/v1/timings';

  /// Ambil jadwal sholat berdasarkan koordinat pengguna.
  /// [method] default = 20 (Kemenag Indonesia)
  Future<PrayerTimes> fetchPrayerTimesByLocation({
    required double latitude,
    required double longitude,
    int method = 20,
  }) async {
    final uri = Uri.parse('$_baseUrl?latitude=$latitude&longitude=$longitude&method=$method');

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat jadwal sholat (${response.statusCode})');
    }

    final Map<String, dynamic> jsonBody = json.decode(response.body);
    return PrayerTimes.fromMap(jsonBody);
  }
}
