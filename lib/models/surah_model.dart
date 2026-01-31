class Surah {
  final int number;
  final int ayatCount;
  final String name;
  final String arabName;
  final String revelationPlace;

  Surah({
    required this.number,
    required this.ayatCount,
    required this.name,
    required this.arabName,
    required this.revelationPlace,
  });

  factory Surah.fromMap(Map<String, dynamic> map) {
    return Surah(
      number: map['number'] ?? 0,
      ayatCount: map['numberOfVerses'] ?? 0,
      name: map['name']?['transliteration']?['id'] ?? '',
      arabName: map['name']?['short'] ?? '',
      revelationPlace: map['revelation']?['id'] ?? '',
    );
  }
}
