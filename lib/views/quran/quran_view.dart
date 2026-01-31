import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../widgets/ui/card.dart';
import '../../widgets/ui/badge.dart' as custom_badge;
import '../../controllers/quran_controller.dart';

class QuranView extends StatefulWidget {
  const QuranView({super.key});

  @override
  State<QuranView> createState() => _QuranViewState();
}

class _QuranViewState extends State<QuranView> {
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<QuranController>(context);
    final filtered =
        controller.surahs.where((s) {
          final q = searchQuery.toLowerCase();
          return s.name.toLowerCase().contains(q) || s.arabName.contains(q);
        }).toList();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(32),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Al‑Qur’an",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: const InputDecoration(
                      hintText: "Cari surah...",
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) => setState(() => searchQuery = value),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            if (controller.isLoading)
              const Center(child: CircularProgressIndicator())
            else
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  children:
                      filtered.map((surah) {
                        return GestureDetector(
                          onTap: () {
                            Get.toNamed(
                              '/quran_view/ayat_detail_view',
                              arguments: {
                                'surahNumber': surah.number,
                                'surahName': surah.name,
                                'surahArabName': surah.arabName,
                                'ayatCount': surah.ayatCount,
                              },
                            );
                          },
                          child: AppCard(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        0xFF2E7D32,
                                      ).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      "${surah.number}",
                                      style: const TextStyle(
                                        color: Color(0xFF2E7D32),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          surah.name,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            custom_badge.Badge(
                                              text: surah.revelationPlace,
                                              variant:
                                                  custom_badge
                                                      .BadgeVariant
                                                      .outline,
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              "${surah.ayatCount} Ayat",
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    surah.arabName,
                                    textDirection: TextDirection.rtl,
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      fontFamily: 'ScheherazadeNew',
                                      fontSize: 26,
                                      color: Color(0xFF2E7D32),
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
