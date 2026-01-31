import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/hijri_date_model.dart';

class HijriCalendarService {
  static const String _baseUrl = 'https://api.aladhan.com/v1';

  /// Ambil kalender hijriyah bulanan berdasarkan latitude & longitude
  Future<List<HijriDate>> fetchMonthlyHijriCalendar({
    required int month,
    required int year,
    required double latitude,
    required double longitude,
    int method = 2, // metode perhitungan
  }) async {
    final uri = Uri.parse(
        '$_baseUrl/hijriCalendar?latitude=$latitude&longitude=$longitude&method=$method&month=$month&year=$year');

    final resp = await http.get(uri, headers: {
      "User-Agent": "FlutterApp",
      "Accept": "application/json"
    });

    if (resp.statusCode != 200) {
      throw Exception('Gagal memuat kalender hijriyah (${resp.statusCode})');
    }

    final jsonBody = json.decode(resp.body);
    final data = jsonBody['data'] as List<dynamic>;
    return HijriDate.fromList(data);
  }

  /// Ambil tanggal hijriyah hari ini
  Future<HijriDate> fetchTodayHijriDate({
    DateTime? date,
    required double latitude,
    required double longitude,
    int method = 2,
  }) async {
    final now = date ?? DateTime.now();
    final formatted =
        "${now.day.toString().padLeft(2, '0')}-"
        "${now.month.toString().padLeft(2, '0')}-"
        "${now.year}";

    final uri = Uri.parse(
        '$_baseUrl/gToH?date=$formatted&latitude=$latitude&longitude=$longitude&method=$method');

    final resp = await http.get(uri, headers: {
      "User-Agent": "FlutterApp",
      "Accept": "application/json"
    });

    if (resp.statusCode != 200) {
      throw Exception('Gagal memuat tanggal Hijriyah');
    }

    final jsonBody = json.decode(resp.body);
    final data = jsonBody['data'];
    return HijriDate.fromMap(data);
  }
}
