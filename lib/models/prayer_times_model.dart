import 'dart:convert';

class PrayerTimes {
  final String date;
  final String fajr;
  final String sunrise;
  final String dhuhr;
  final String asr;
  final String maghrib;
  final String isha;
  final String imsak;

  PrayerTimes({
    required this.date,
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    required this.imsak,
  });

  factory PrayerTimes.fromMap(Map<String, dynamic> map) {
    final data = map['data'] ?? map;
    final timings = data['timings'] ?? {};

    return PrayerTimes(
      date: data['date']?['readable'] ?? '',
      fajr: timings['Fajr'] ?? '',
      sunrise: timings['Sunrise'] ?? '',
      dhuhr: timings['Dhuhr'] ?? '',
      asr: timings['Asr'] ?? '',
      maghrib: timings['Maghrib'] ?? '',
      isha: timings['Isha'] ?? '',
      imsak: timings['Imsak'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'date': date,
        'fajr': fajr,
        'sunrise': sunrise,
        'dhuhr': dhuhr,
        'asr': asr,
        'maghrib': maghrib,
        'isha': isha,
        'imsak': imsak,
      };

  String toJson() => json.encode(toMap());
}
