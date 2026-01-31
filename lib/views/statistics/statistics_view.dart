import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../widgets/ui/card.dart';
import '../../widgets/ui/progress.dart';

class StatisticsView extends StatelessWidget {
  const StatisticsView({super.key});

  // Dummy weekly data
  final List<Map<String, dynamic>> weeklyData = const [
    {'day': 'Sen', 'pages': 8},
    {'day': 'Sel', 'pages': 12},
    {'day': 'Rab', 'pages': 6},
    {'day': 'Kam', 'pages': 15},
    {'day': 'Jum', 'pages': 10},
    {'day': 'Sab', 'pages': 18},
    {'day': 'Min', 'pages': 14},
  ];

  // Dummy achievements
  final List<Map<String, dynamic>> achievements = const [
    {'label': '7 Hari Beruntun', 'value': '12 hari', 'color': Color(0xFF009688)},
    {'label': 'Surah Selesai', 'value': '23/114', 'color': Color(0xFFFFC107)},
    {'label': 'Total Waktu', 'value': '24j 15m', 'color': Color(0xFF009688)},
    {'label': 'Hari Aktif', 'value': '45 hari', 'color': Color(0xFFFFC107)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF009688), Color(0xFF00796B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left, color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Statistik Tilawah',
                            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text("Progress bacaan Al-Qur'an",
                            style: TextStyle(color: Colors.white70, fontSize: 14)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Overall Progress Card
              AppCard(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: const Color(0xFF009688).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.trending_up, color: Color(0xFF009688)),
                          ),
                          const SizedBox(width: 12),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Progress Al-Qur'an", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                              SizedBox(height: 4),
                              Text("30 Juz • 114 Surah", style: TextStyle(color: Colors.grey)),
                            ],
                          ),
                          const Spacer(),
                          const Text("18%", style: TextStyle(fontSize: 20, color: Color(0xFF009688))),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const ProgressBar(value: 0.18, height: 6),
                      const SizedBox(height: 12),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _ProgressStat(value: '109', label: 'Halaman dibaca', color: Color(0xFF009688)),
                          _ProgressStat(value: '495', label: 'Halaman tersisa', color: Color(0xFFFFC107)),
                          _ProgressStat(value: '604', label: 'Total halaman', color: Color(0xFF009688)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Achievements
              GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 3 / 2,
                ),
                itemCount: achievements.length,
                itemBuilder: (context, index) {
                  final achievement = achievements[index];
                  return AppCard(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_circle, color: achievement['color'], size: 28),
                        const SizedBox(height: 8),
                        Text(achievement['label'], style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        const SizedBox(height: 4),
                        Text(achievement['value'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              // Weekly Bar Chart
              AppCard(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text("Bacaan Minggu Ini", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 200,
                        child: BarChart(
                          BarChartData(
                            alignment: BarChartAlignment.spaceAround,
                            maxY: 20,
                            barTouchData: BarTouchData(enabled: true),
                            titlesData: FlTitlesData(
                              leftTitles: const AxisTitles(
                                sideTitles: SideTitles(showTitles: true, reservedSize: 28),
                              ),
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  getTitlesWidget: (value, meta) {
                                    final index = value.toInt();
                                    if (index >= 0 && index < weeklyData.length) {
                                      return Text(weeklyData[index]['day'], style: const TextStyle(color: Colors.grey, fontSize: 12));
                                    }
                                    return const SizedBox.shrink();
                                  },
                                  reservedSize: 28,
                                ),
                              ),
                            ),
                            borderData: FlBorderData(show: false),
                            gridData: const FlGridData(show: true, drawHorizontalLine: true),
                            barGroups: weeklyData.asMap().entries.map((entry) {
                              return BarChartGroupData(
                                x: entry.key,
                                barRods: [
                                  BarChartRodData(
                                    toY: entry.value['pages'].toDouble(),
                                    color: const Color(0xFF009688),
                                    width: 16,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Monthly Target Example
              AppCard(
                color: const Color(0xFF009688).withOpacity(0.05),
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.flag, color: Color(0xFF009688)),
                          SizedBox(width: 8),
                          Text("Target Bulan Ini", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        ],
                      ),
                      SizedBox(height: 12),
                      _TargetProgress(label: "Baca 5 Juz", progress: 50),
                      _TargetProgress(label: "Selesaikan 10 Surah", progress: 70),
                      _TargetProgress(label: "Baca 25 hari beruntun", progress: 48),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Reusable Progress Stat
class _ProgressStat extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const _ProgressStat({required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey), textAlign: TextAlign.center),
      ],
    );
  }
}

// Reusable Target Progress
class _TargetProgress extends StatelessWidget {
  final String label;
  final double progress; // 0-100
  const _TargetProgress({required this.label, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              Text("${progress.toInt()}%", style: const TextStyle(fontSize: 12, color: Color(0xFF009688))),
            ],
          ),
          const SizedBox(height: 4),
          ProgressBar(value: progress / 100, height: 6),
        ],
      ),
    );
  }
}
