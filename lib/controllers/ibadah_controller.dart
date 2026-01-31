import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/prayer_times_model.dart';
import '../models/hijri_date_model.dart';
import '../models/qibla_model.dart';
import '../services/prayer_time_service.dart';
import '../services/hijri_calendar_service.dart';
import '../services/qibla_service.dart';

class IbadahController with ChangeNotifier {
  final PrayerTimeService _prayerService = PrayerTimeService();
  final HijriCalendarService _hijriService = HijriCalendarService();
  final QiblaService _qiblaService = QiblaService();

  PrayerTimes? _prayerTimes;
  List<HijriDate> _monthlyHijri = [];
  HijriDate? _todayHijri;
  QiblaDirection? qiblaDirection;

  bool _isLoadingPrayer = false;
  bool _isLoadingHijri = false;
  String? _errorPrayer;
  String? _errorHijri;

  PrayerTimes? get prayerTimes => _prayerTimes;
  List<HijriDate> get monthlyHijri => _monthlyHijri;
  HijriDate? get todayHijri => _todayHijri;

  bool get isLoadingPrayer => _isLoadingPrayer;
  bool get isLoadingHijri => _isLoadingHijri;

  String? get errorPrayer => _errorPrayer;
  String? get errorHijri => _errorHijri;

  static const _cachePrayerKey = 'cache_prayer_times';
  static const _cacheHijriKey = 'cache_today_hijri';

  Future<void> loadCache() async {
    final prefs = await SharedPreferences.getInstance();
    final prayerCache = prefs.getString(_cachePrayerKey);
    final hijriCache = prefs.getString(_cacheHijriKey);

    if (prayerCache != null) {
      try {
        _prayerTimes = PrayerTimes.fromMap(json.decode(prayerCache));
      } catch (_) {}
    }

    if (hijriCache != null) {
      try {
        _todayHijri = HijriDate.fromMap(json.decode(hijriCache));
      } catch (_) {}
    }
    notifyListeners();
  }

  Future<void> loadPrayerTimes() async {
    _isLoadingPrayer = true;
    _errorPrayer = null;
    notifyListeners();

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception('Izin lokasi ditolak permanen.');
      }

      final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      _prayerTimes = await _prayerService.fetchPrayerTimesByLocation(
        latitude: pos.latitude,
        longitude: pos.longitude,
      );
      await _savePrayerCache(_prayerTimes!);

      qiblaDirection = await _qiblaService.fetchQibla(
        pos.latitude,
        pos.longitude,
      );

      await loadHijriCalendar(lat: pos.latitude, lon: pos.longitude);
    } catch (e) {
      _errorPrayer = "Gagal memuat data sholat: $e";
    } finally {
      _isLoadingPrayer = false;
      notifyListeners();
    }
  }

  Future<void> loadHijriCalendar({required double lat, required double lon}) async {
    _isLoadingHijri = true;
    _errorHijri = null;
    notifyListeners();

    try {
      final now = DateTime.now();
      final todayHijriData = await _hijriService.fetchTodayHijriDate(
        latitude: lat,
        longitude: lon,
      );
      final hijriMonthData = await _hijriService.fetchMonthlyHijriCalendar(
        month: now.month,
        year: now.year,
        latitude: lat,
        longitude: lon,
      );

      _todayHijri = todayHijriData;
      _monthlyHijri = hijriMonthData;

      await _saveHijriCache(todayHijriData);
    } catch (e) {
      _errorHijri = "Gagal memuat kalender hijriyah: $e";
    } finally {
      _isLoadingHijri = false;
      notifyListeners();
    }
  }

  Future<void> _savePrayerCache(PrayerTimes times) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cachePrayerKey, times.toJson());
  }

  Future<void> _saveHijriCache(HijriDate date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cacheHijriKey, date.toJson());
  }
}
