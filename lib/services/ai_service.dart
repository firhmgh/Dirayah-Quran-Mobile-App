import '../models/ayat_model.dart';

class AIService {
  // Dummy search function
  Future<List<Ayat>> searchAyat(String query) async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      Ayat(
        number: 1,
        surahNumber: 1,
        arab: 'بسم الله الرحمن الرحيم',
        translation: 'Dengan nama Allah Yang Maha Pengasih, Maha Penyayang',
        tafsir: 'Tafsir contoh',
        audioUrl: '',
      ),
    ];
  }
}
