import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';

import '../../controllers/ibadah_controller.dart';
import '../../widgets/ui/card.dart';
import '../../widgets/ui/badge.dart' as custom_badge;

class IbadahView extends StatefulWidget {
  const IbadahView({super.key});

  @override
  State<IbadahView> createState() => _IbadahViewState();
}

class _IbadahViewState extends State<IbadahView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final double qiblaDirection = 292;
  Timer? _countdownTimer;
  Duration _timeLeft = Duration.zero;
  String _nextPrayer = "";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);

    Future.microtask(() async {
      final ctrl = context.read<IbadahController>();
      await ctrl.loadCache();
      await _requestLocationAndLoadPrayer(ctrl);
      await _loadHijri(ctrl);
    });

    _tabController.addListener(() async {
      if (_tabController.indexIsChanging) return;
      final ctrl = context.read<IbadahController>();
      if (!mounted) return;

      if (_tabController.index == 0) {
        await _requestLocationAndLoadPrayer(ctrl);
      } else if (_tabController.index == 3) {
        await _loadHijri(ctrl);
      }
    });
  }

  Future<void> _requestLocationAndLoadPrayer(IbadahController ctrl) async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception('Izin lokasi ditolak permanen.');
      }

      await ctrl.loadPrayerTimes();
      if (!mounted) return;
      _updateCountdown();
    } catch (e) {
      if (!mounted) return;
      debugPrint('Error lokasi/sholat: $e');
    }
  }

  Future<void> _loadHijri(IbadahController ctrl) async {
    try {
      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      await ctrl.loadHijriCalendar(lat: pos.latitude, lon: pos.longitude);
    } catch (e) {
      if (!mounted) return;
      debugPrint('Error load hijri: $e');
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _updateCountdown() {
    final ctrl = context.read<IbadahController>();
    final pt = ctrl.prayerTimes;
    if (pt == null) return;

    final now = DateTime.now();
    final times = {
      // "Imsak": pt.imsak,
      "Subuh": pt.fajr,
      // "Terbit": pt.sunrise,
      "Dzuhur": pt.dhuhr,
      "Ashar": pt.asr,
      "Maghrib": pt.maghrib,
      "Isya": pt.isha,
    };

    DateTime? next;
    String? nextName;
    for (var entry in times.entries) {
      final parsed = _parseTime(entry.value);
      if (parsed.isAfter(now)) {
        next = parsed;
        nextName = entry.key;
        break;
      }
    }

    if (next == null) {
      next = _parseTime(pt.imsak).add(const Duration(days: 1));
      nextName = "Imsak";
    }

    setState(() {
      _nextPrayer = nextName ?? "";
      _timeLeft = next!.difference(now);
    });

    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      final diff = next!.difference(DateTime.now());
      if (diff.isNegative) {
        _updateCountdown();
      } else {
        setState(() => _timeLeft = diff);
      }
    });
  }

  DateTime _parseTime(String timeStr) {
    final now = DateTime.now();
    final parts = timeStr.split(':');
    return DateTime(
      now.year,
      now.month,
      now.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(d.inHours)}:${twoDigits(d.inMinutes.remainder(60))}:${twoDigits(d.inSeconds.remainder(60))}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Ibadah",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Panduan ibadah harian Anda",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),

          // Tabs
          TabBar(
            controller: _tabController,
            indicatorColor: const Color(0xFF2E7D32),
            labelColor: const Color(0xFF2E7D32),
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(icon: Icon(Icons.access_time), text: "Sholat"),
              Tab(icon: Icon(Icons.explore), text: "Kiblat"),
              Tab(icon: Icon(Icons.menu_book), text: "Doa"),
              Tab(icon: Icon(Icons.calendar_today), text: "Kalender"),
            ],
          ),

          // Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPrayerTimesTab(),
                _buildQiblaTab(),
                _buildDuasTab(),
                _buildCalendarTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===================== TAB Sholat =====================
  Widget _buildPrayerTimesTab() {
    return Consumer<IbadahController>(
      builder: (context, ctrl, _) {
        if (ctrl.isLoadingPrayer) {
          return const Center(child: CircularProgressIndicator());
        }
        if (ctrl.errorPrayer != null) {
          return Center(
            child: Text(
              ctrl.errorPrayer!,
              style: const TextStyle(color: Colors.red),
            ),
          );
        }
        final pt = ctrl.prayerTimes;
        if (pt == null) {
          return const Center(child: Text("Tidak ada data jadwal sholat"));
        }

        final times = [
          // {"name": "Imsak", "time": pt.imsak},
          {"name": "Subuh", "time": pt.fajr},
          // {"name": "Terbit", "time": pt.sunrise},
          {"name": "Dzuhur", "time": pt.dhuhr},
          {"name": "Ashar", "time": pt.asr},
          {"name": "Maghrib", "time": pt.maghrib},
          {"name": "Isya", "time": pt.isha},
        ];

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPrayerHeader(),
                const SizedBox(height: 16),
                ...times.map((e) => _buildPrayerRow(e['name']!, e['time']!)),
                const SizedBox(height: 24),
                _buildCountdown(),
              ],
            ),
          ),
        );
      },
    );
  }

  // ===================== TAB Kalender =====================
  Widget _buildCalendarTab() {
    return Consumer<IbadahController>(
      builder: (context, ctrl, _) {
        if (ctrl.isLoadingHijri) {
          return const Center(child: CircularProgressIndicator());
        }
        if (ctrl.errorHijri != null) {
          return Center(
            child: Text(
              ctrl.errorHijri!,
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        final hijriList = ctrl.monthlyHijri;
        final today = ctrl.todayHijri;

        if (hijriList.isEmpty && today == null) {
          return const Center(child: Text("Tidak ada data kalender hijriyah"));
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (today != null)
              AppCard(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                child: ListTile(
                  leading: const Icon(Icons.today, color: Color(0xFF2E7D32)),
                  title: Text("Hari ini: ${today.hijri}"),
                  subtitle: Text(
                    "${today.weekday}, Gregorian: ${today.gregorian}",
                  ),
                ),
              ),
            ...hijriList.map(
              (d) => AppCard(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                child: ListTile(
                  leading: const Icon(Icons.event, color: Color(0xFF2E7D32)),
                  title: Text("${d.month} ${d.year}"),
                  subtitle: Text(
                    "${d.weekday}, ${d.hijri} | Gregorian: ${d.gregorian}",
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ===================== TAB Kiblat & Doa =====================
  Widget _buildQiblaTab() {
    return Consumer<IbadahController>(
      builder: (context, ctrl, _) {
        final direction = ctrl.qiblaDirection?.direction ?? qiblaDirection;
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Arah Kiblat",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Text(
                "Lokasi saat ini",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Colors.green.shade100, Colors.white],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  Transform.rotate(
                    angle: direction * pi / 180,
                    child: const Icon(
                      Icons.navigation,
                      size: 60,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                "${direction.toStringAsFixed(1)}° dari Utara",
                style: const TextStyle(color: Color(0xFF2E7D32)),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDuasTab() {
    final dailyDuas = [
      {
        'title': 'Doa Bangun Tidur',
        'arabic':
            'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ',
        'latin':
            "Alhamdulillahil-ladzi ahyana ba'da ma amatana wa ilaihin-nushur",
        'meaning':
            "Segala puji bagi Allah yang telah menghidupkan kami setelah mematikan kami dan kepada-Nya kebangkitan.",
      },
      {
        'title': 'Doa Keluar Rumah',
        'arabic':
            'بِسْمِ اللَّهِ تَوَكَّلْتُ عَلَى اللَّهِ لاَ حَوْلَ وَلاَ قُوَّةَ إِلاَّ بِاللَّهِ',
        'latin':
            "Bismillah, tawakkaltu 'alallah, la hawla wa la quwwata illa billah",
        'meaning':
            "Dengan nama Allah, aku bertawakkal kepada Allah, tiada daya dan kekuatan kecuali dengan pertolongan Allah.",
      },
      {
        'title': 'Doa Sebelum Makan',
        'arabic': 'بِسْمِ اللَّهِ وَعَلَى بَرَكَةِ اللَّهِ',
        'latin': "Bismillah wa 'ala barakatillah",
        'meaning': "Dengan nama Allah dan atas berkah Allah.",
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: dailyDuas.length,
      itemBuilder: (context, i) {
        final dua = dailyDuas[i];
        return AppCard(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dua['title']!,
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF2E7D32),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                dua['arabic']!,
                style: const TextStyle(fontSize: 22),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                "Latin: ${dua['latin']}",
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 4),
              Text("Artinya: ${dua['meaning']}"),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPrayerHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Jadwal Sholat",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              DateFormat("EEEE, d MMMM yyyy", "id_ID").format(DateTime.now()),
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
        custom_badge.Badge(text: "5 Waktu"),
      ],
    );
  }

  Widget _buildPrayerRow(String name, String time) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(time, style: const TextStyle(color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildCountdown() {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0x1AC8A951), Colors.transparent],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(bottom: 4),
            child: Text(
              "Waktu sholat berikutnya",
              style: TextStyle(fontSize: 13, color: Color(0xFF737373)),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _nextPrayer,
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF2E7D32),
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                _formatDuration(_timeLeft),
                style: const TextStyle(
                  fontSize: 24,
                  color: Color(0xFF2E7D32),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
