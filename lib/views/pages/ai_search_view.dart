import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../widgets/ui/card.dart';
import '../../widgets/ui/input.dart';
import '../../widgets/ui/badge.dart' as custom_badge;

class AISearchView extends StatefulWidget {
  final VoidCallback onOpenQuran;
  final VoidCallback onOpenChatAI;

  const AISearchView({
    super.key,
    required this.onOpenQuran,
    required this.onOpenChatAI,
  });

  @override
  State<AISearchView> createState() => _AISearchViewState();
}

class _AISearchViewState extends State<AISearchView> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, dynamic>> results = [];
  bool isSearching = false;

  final List<String> sampleSearches = [
    'Ayat tentang kesabaran',
    'Hukum riba dalam Islam',
    'Kisah Nabi Musa',
    'Tanda-tanda hari kiamat',
  ];

  final List<Map<String, dynamic>> mockResults = [
    {
      'surah': 'Al-Baqarah',
      'verse': 155,
      'arabic': 'وَلَنَبْلُوَنَّكُم بِشَيْءٍ مِّنَ الْخَوْفِ وَالْجُوعِ',
      'translation':
          'Dan Kami pasti akan menguji kamu dengan sedikit ketakutan, kelaparan...',
      'relevance': 95,
      'context':
          'Ayat ini menjelaskan tentang ujian yang akan dialami manusia dan pentingnya kesabaran dalam menghadapinya.',
    },
    {
      'surah': 'Ali Imran',
      'verse': 200,
      'arabic': 'يَا أَيُّهَا الَّذِينَ آمَنُوا اصْبِرُوا وَصَابِرُوا',
      'translation':
          'Wahai orang-orang yang beriman! Bersabarlah kamu dan kuatkanlah kesabaranmu...',
      'relevance': 92,
      'context':
          'Perintah untuk bersabar dan istiqomah dalam menghadapi berbagai cobaan hidup.',
    },
  ];

  void handleSearch(String query) {
    if (query.isEmpty) return;

    setState(() {
      isSearching = true;
    });

    Future.delayed(const Duration(milliseconds: 800), () {
      setState(() {
        results = mockResults;
        isSearching = false;
      });
    });
  }

  void clearSearch() {
    setState(() {
      _controller.clear();
      results.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          children: [
            // Header with Gradient
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF009688), Color(0xFF00796B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(36),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFC107),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.auto_awesome,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI Dirayah',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Pencarian Cerdas Al-Qur\'an',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Search Bar
                  Input(
                    controller: _controller,
                    hintText: 'Cari makna atau tema ayat...',
                    onChanged: (value) {},
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => handleSearch(_controller.text),
                    child: const Text('Cari'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: buildBody(),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBody() {
    if (isSearching) {
      return Column(
        children: List.generate(
          3,
          (index) => AppCard(
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(height: 16, color: Colors.grey[200]),
                  const SizedBox(height: 8),
                  Container(height: 24, color: Colors.grey[200]),
                  const SizedBox(height: 8),
                  Container(height: 16, color: Colors.grey[200]),
                  const SizedBox(height: 8),
                  Container(height: 24, color: Colors.grey[200]),
                ],
              ),
            ),
          ).animate().fade(duration: 600.ms).slideY(begin: 0.1),
        ),
      );
    }

    if (results.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Chat AI Button
          AppCard(
            child: InkWell(
              onTap: widget.onOpenChatAI,
              borderRadius: BorderRadius.circular(24),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF009688), Color(0xFF00796B)],
                        ),
                      ),
                      child: const Icon(Icons.message, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Chatbot Qur\'ani',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Tanya jawab interaktif seputar Al-Qur\'an',
                            style: TextStyle(color: Color(0xFF6B7280)),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward, color: Color(0xFF6B7280)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                sampleSearches
                    .map(
                      (s) => ElevatedButton(
                        onPressed: () => handleSearch(s),
                        child: Text(s),
                      ),
                    )
                    .toList(),
          ),
          const SizedBox(height: 16),
          // Features
          Column(
            children: [
              AppCard(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFF009688).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.auto_awesome,
                          color: Color(0xFF009688),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pencarian Kontekstual',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Temukan ayat berdasarkan makna dan konteks, bukan hanya kata kunci',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF212a3b),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              AppCard(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFC107).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.book, color: Color(0xFFFFC107)),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tafsir Terintegrasi',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Dapatkan penjelasan lengkap untuk setiap hasil pencarian',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: AppCard(
                  color: Colors.teal.withOpacity(0.05),
                  child: const Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '💡 Tips Pencarian',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '• Gunakan pertanyaan lengkap untuk hasil lebih akurat\n'
                          '• Cari berdasarkan tema, bukan hanya kata kunci\n'
                          '• Gunakan bahasa Indonesia atau Arab',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // const SizedBox(height: 12),
              // AppCard(
              //   color: Colors.teal.withOpacity(0.05),
              //   child: Padding(
              //     padding: const EdgeInsets.all(16),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: const [
              //         Text(
              //           '💡 Tips Pencarian',
              //           style: TextStyle(
              //             fontSize: 16,
              //             fontWeight: FontWeight.bold,
              //           ),
              //         ),
              //         SizedBox(height: 8),
              //         Text(
              //           '• Gunakan pertanyaan lengkap untuk hasil lebih akurat\n'
              //           '• Cari berdasarkan tema, bukan hanya kata kunci\n'
              //           '• Gunakan bahasa Indonesia atau Arab',
              //           style: TextStyle(
              //             fontSize: 14,
              //             color: Color(0xFF6B7280),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
        ],
      );
    }

    // Render search results
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Hasil Pencarian',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            custom_badge.Badge(text: '${results.length} ayat ditemukan'),
          ],
        ),
        const SizedBox(height: 12),
        Column(
          children:
              results
                  .map(
                    (res) => AppCard(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '${res['surah']}:${res['verse']}',
                                  style: const TextStyle(
                                    color: Color(0xFF009688),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                custom_badge.Badge(
                                  text: '${res['relevance']}%',
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              res['arabic'],
                              style: const TextStyle(
                                fontSize: 24,
                                fontFamily: 'ScheherazadeNew',
                              ),
                              textAlign: TextAlign.right,
                            ),
                            const SizedBox(height: 8),
                            Text(res['translation']),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.auto_awesome,
                                    color: Color(0xFFFFC107),
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      res['context'],
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () {},
                                    child: const Text('Lihat Tafsir'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: widget.onOpenQuran,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF009688),
                                    ),
                                    child: const Text('Baca Lengkap'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: clearSearch,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          child: const Text('Pencarian Baru'),
        ),
      ],
    );
  }
}
