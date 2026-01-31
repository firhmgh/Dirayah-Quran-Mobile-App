class Ayat {
  final int number; // Nomor ayat dalam surah
  final int surahNumber; // Nomor surah
  final String arab; // Teks Arab
  final String translation; // Terjemahan
  final String tafsir; // Tafsir
  final String audioUrl; // URL audio

  Ayat({
    required this.number,
    required this.surahNumber,
    required this.arab,
    required this.translation,
    required this.tafsir,
    this.audioUrl = '',
  });

  factory Ayat.fromMap(Map<String, dynamic> map, int surahNumber) {
    // Nomor ayat
    final numberMap = map['number'] as Map<String, dynamic>? ?? {};
    final number = numberMap['inSurah'] as int? ?? 0;

    // Teks Arab
    final arab = map['text']?['arab'] as String? ?? '';

    // Terjemahan
    final translation = map['translation']?['id'] as String? ?? '';

    // Tafsir (ambil string panjang jika tersedia)
    String tafsir = '';
    if (map['tafsir'] != null && map['tafsir']['id'] != null) {
      final t = map['tafsir']['id'];
      if (t is String) {
        tafsir = t;
      } else if (t is Map<String, dynamic>) {
        tafsir = t['long'] ?? t['short'] ?? '';
      }
    }

    // Audio URL utama
    final audioUrl = map['audio']?['primary'] as String? ?? '';

    return Ayat(
      number: number,
      surahNumber: surahNumber,
      arab: arab,
      translation: translation,
      tafsir: tafsir,
      audioUrl: audioUrl,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'number': number,
      'surahNumber': surahNumber,
      'arab': arab,
      'translation': translation,
      'tafsir': tafsir,
      'audioUrl': audioUrl,
    };
  }
}
