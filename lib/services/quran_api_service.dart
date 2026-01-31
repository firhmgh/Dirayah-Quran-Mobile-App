import 'dart:convert';
import 'package:dirayah_quran/models/prebismillah_model.dart';
import 'package:http/http.dart' as http;
import '../models/surah_model.dart';
import '../models/ayat_model.dart';


class QuranApiService {
  static const String baseUrl = "https://api.quran.gading.dev";

  Future<List<Surah>> fetchSurahs() async {
    final response = await http.get(Uri.parse('$baseUrl/surah'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body)['data'] as List;
      return data.map((e) => Surah.fromMap(e)).toList();
    } else {
      throw Exception('Gagal load surah');
    }
  }

  Future<Map<String, dynamic>> fetchSurahDetail(int surahNumber) async {
  final response = await http.get(Uri.parse('$baseUrl/surah/$surahNumber'));

  if (response.statusCode == 200) {
    final jsonData = json.decode(response.body)['data'] as Map<String, dynamic>;
    final preBismillah = PreBismillah.fromMap(jsonData['preBismillah'] ?? {});
    final ayatData = jsonData['verses'] as List<dynamic>;
    final ayatList = ayatData
        .map((v) => Ayat.fromMap(v as Map<String, dynamic>, surahNumber))
        .toList();

    return {
      'preBismillah': preBismillah,
      'ayatList': ayatList,
    };
  } else {
    throw Exception('Gagal load surah detail');
  }
}
}
