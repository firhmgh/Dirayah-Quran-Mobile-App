import 'package:dirayah_quran/models/prebismillah_model.dart';
import 'package:flutter/material.dart';
import '../models/surah_model.dart';
import '../models/ayat_model.dart';
import '../services/quran_api_service.dart';

class QuranController extends ChangeNotifier {
  final QuranApiService _apiService = QuranApiService();

  List<Surah> surahs = [];
  List<Ayat> ayatList = [];
  PreBismillah? preBismillah;
  bool isLoading = false;

  Future<void> loadSurahs() async {
    isLoading = true;
    notifyListeners();
    try {
      surahs = await _apiService.fetchSurahs();
    } catch (e) {
      debugPrint('Error loadSurahs: $e');
      surahs = [];
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAyatWithPreBismillah(int surahNumber) async {
    isLoading = true;
    notifyListeners();
    try {
      final data = await _apiService.fetchSurahDetail(surahNumber);

      final preBismillahMap = data['preBismillah'] as PreBismillah?;
      if (preBismillahMap != null && preBismillahMap.arab.isNotEmpty) {
        preBismillah = preBismillahMap;
      } else {
        preBismillah = null;
      }

      // Ambil hanya ayat sebenarnya, tanpa preBismillah
      ayatList =
          (data['ayatList'] as List<Ayat>).where((v) {
            // Bisa tambahkan pengecekan jika API kadang mengirim ayat preBismillah
            return !(preBismillah != null && v.arab == preBismillah!.arab);
          }).toList();
    } catch (e, st) {
      debugPrint('Error loadAyatWithPreBismillah: $e');
      debugPrint('$st');
      ayatList = [];
      preBismillah = null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
