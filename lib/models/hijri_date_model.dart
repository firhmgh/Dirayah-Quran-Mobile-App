import 'dart:convert';

class HijriDate {
  final String gregorian;
  final String hijri;
  final String weekday;
  final String month;
  final String year;

  HijriDate({
    required this.gregorian,
    required this.hijri,
    required this.weekday,
    required this.month,
    required this.year,
  });

  factory HijriDate.fromMap(Map<String, dynamic> map) {
    final hijriData = map['hijri'] ?? {};
    final gregData = map['gregorian'] ?? {};
    return HijriDate(
      gregorian: gregData['date'] ?? '',
      hijri: hijriData['date'] ?? '',
      weekday: hijriData['weekday']?['en'] ?? '',
      month: hijriData['month']?['en'] ?? '',
      year: hijriData['year'] ?? '',
    );
  }

  static List<HijriDate> fromList(List<dynamic> list) {
    return list.map((e) => HijriDate.fromMap(e)).toList();
  }

  Map<String, dynamic> toMap() => {
        'gregorian': gregorian,
        'hijri': hijri,
        'weekday': weekday,
        'month': month,
        'year': year,
      };

  String toJson() => json.encode(toMap());
}
