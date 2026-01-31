import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:get/get.dart';

import '../../controllers/quran_controller.dart';
import '../../widgets/ui/card.dart';
import '../../models/ayat_model.dart';
import '../../services/audio/audio_manager.dart';

class AyatDetailView extends StatefulWidget {
  final int surahNumber;
  final String surahName;
  final String surahArabName;
  final int ayatCount;
  final VoidCallback? onBack;

  const AyatDetailView({
    super.key,
    required this.surahNumber,
    required this.surahName,
    required this.surahArabName,
    required this.ayatCount,
    this.onBack,
  });

  @override
  State<AyatDetailView> createState() => _AyatDetailViewState();
}

class _AyatDetailViewState extends State<AyatDetailView> {
  bool showTafsir = false;

  @override
  void initState() {
    super.initState();
    Provider.of<QuranController>(
      context,
      listen: false,
    ).loadAyatWithPreBismillah(widget.surahNumber);
  }

  void _toggleTafsir() => setState(() => showTafsir = !showTafsir);

  void _goBack() {
    if (widget.onBack != null) {
      widget.onBack!();
    } else {
      Get.back();
    }
  }

  void _copyAyat(Ayat verse) {
    Clipboard.setData(
      ClipboardData(text: "${verse.arab}\n${verse.translation}"),
    );
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Ayat disalin ke clipboard")));
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<QuranController>(context);
    final audioManager = Provider.of<AudioManager>(context);

    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: _goBack,
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.surahName,
                        style: const TextStyle(
                          fontFamily: 'ScheherazadeNew',
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "${widget.surahArabName} • ${widget.ayatCount} Ayat",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 14,
                          fontFamily: 'ScheherazadeNew',
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.bookmark_border, color: Colors.white),
                ),
              ],
            ),
          ),

          Expanded(
            child:
                controller.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        if (widget.surahNumber != 9 &&
                            controller.preBismillah != null)
                          AppCard(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(width: 32, height: 32),
                                      const Spacer(),
                                      Row(
                                        children: [
                                          if (controller
                                              .preBismillah!
                                              .audioUrl
                                              .isNotEmpty)
                                            IconButton(
                                              onPressed:
                                                  () =>
                                                      audioManager.toggleAudio(
                                                        controller
                                                            .preBismillah!
                                                            .audioUrl,
                                                        0,
                                                      ),
                                              icon: Icon(
                                                audioManager.currentAyat == 0
                                                    ? Icons.stop
                                                    : Icons.play_arrow,
                                                color: const Color(0xFF2E7D32),
                                              ),
                                            ),
                                          IconButton(
                                            onPressed: () {
                                              Clipboard.setData(
                                                ClipboardData(
                                                  text:
                                                      "${controller.preBismillah!.arab}\n${controller.preBismillah!.translation}",
                                                ),
                                              );
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                    "Teks disalin ke clipboard",
                                                  ),
                                                ),
                                              );
                                            },
                                            icon: const Icon(
                                              Icons.copy,
                                              color: Color(0xFF2E7D32),
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () {
                                              // nanti bisa diisi share logic (pakai share_plus misalnya)
                                            },
                                            icon: const Icon(
                                              Icons.share,
                                              color: Color(0xFF2E7D32),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),

                                  // Arabic text
                                  Center(
                                    child: Text(
                                      controller.preBismillah!.arab,
                                      style: const TextStyle(
                                        fontSize: 28,
                                        color: Color(0xFF2E7D32),
                                        height: 1.6,
                                        fontFamily: 'ScheherazadeNew',
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  const SizedBox(height: 8),

                                  // Translation
                                  Center(
                                    child: Text(
                                      controller.preBismillah!.translation,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey,
                                        height: 1.5,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        const SizedBox(height: 12),

                        ...controller.ayatList.map((verse) {
                          final isPlaying =
                              audioManager.currentAyat == verse.number;
                          return AppCard(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 32,
                                        height: 32,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFF2E7D32),
                                          shape: BoxShape.circle,
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          "${verse.number}",
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      const Spacer(),
                                      Row(
                                        children: [
                                          if (verse.audioUrl.isNotEmpty)
                                            IconButton(
                                              onPressed:
                                                  () =>
                                                      audioManager.toggleAudio(
                                                        verse.audioUrl,
                                                        verse.number,
                                                      ),
                                              icon: Icon(
                                                isPlaying
                                                    ? Icons.stop
                                                    : Icons.play_arrow,
                                                color: const Color(0xFF2E7D32),
                                              ),
                                            ),
                                          IconButton(
                                            onPressed: () => _copyAyat(verse),
                                            icon: const Icon(
                                              Icons.copy,
                                              color: Color(0xFF2E7D32),
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () {},
                                            icon: const Icon(
                                              Icons.share,
                                              color: Color(0xFF2E7D32),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Directionality(
                                    textDirection: TextDirection.rtl,
                                    child: Align(
                                      alignment: Alignment.centerRight,
                                      child: Text(
                                        verse.arab,
                                        style: const TextStyle(
                                          fontSize: 26,
                                          height: 1.8,
                                          fontFamily: 'ScheherazadeNew',
                                        ),
                                        textAlign: TextAlign.right,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    verse.translation,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[800],
                                      height: 1.6,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  GestureDetector(
                                    onTap: _toggleTafsir,
                                    child: Text(
                                      showTafsir
                                          ? 'Sembunyikan Tafsir'
                                          : 'Lihat Tafsir',
                                      style: const TextStyle(
                                        color: Color(0xFF2E7D32),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  if (showTafsir)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 8),
                                      child: Text(
                                        verse.tafsir,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontStyle: FontStyle.italic,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        }),
                        const SizedBox(height: 24),
                      ],
                    ),
          ),
        ],
      ),
    );
  }
}
