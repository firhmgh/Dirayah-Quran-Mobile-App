import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../widgets/ui/button.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingView extends StatefulWidget {
  final VoidCallback? onComplete;

  const OnboardingView({super.key, this.onComplete});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  int _currentSlide = 0;

  final List<_OnboardingSlide> _slides = [
    _OnboardingSlide(
      icon: LucideIcons.bookOpen,
      title: "Baca Al-Qur'an dengan Mudah",
      description:
          "Akses mushaf digital lengkap dengan terjemahan dan tafsir dalam genggaman Anda",
      image:
          "https://images.unsplash.com/photo-1590720367388-6cdfc716b933?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxxdXJhbiUyMGJvb2slMjBsaWdodHxlbnwxfHx8fDE3NjIxNDYwNzB8MA&ixlib=rb-4.1.0&q=80&w=1080",
    ),
    _OnboardingSlide(
      icon: LucideIcons.sparkles,
      title: "AI Dirayah Cerdas",
      description:
          "Temukan makna ayat dengan pencarian kontekstual berbasis kecerdasan buatan",
      image:
          "https://images.unsplash.com/photo-1603801571246-be066de0c73b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxhcmFiaWMlMjBjYWxsaWdyYXBoeXxlbnwxfHx8fDE3NjIwODc0MDF8MA&ixlib=rb-4.1.0&q=80&w=1080",
    ),
    _OnboardingSlide(
      icon: LucideIcons.heart,
      title: "Ibadah Lebih Khusyuk",
      description:
          "Jadwal sholat, arah kiblat, doa harian, dan kalender hijriah dalam satu aplikasi",
      image:
          "https://images.unsplash.com/photo-1644972351306-0f3a06fdb660?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxpc2xhbWljJTIwbW9zcXVlJTIwbmlnaHR8ZW58MXx8fHwxNzYyMTQ2MDcwfDA&ixlib=rb-4.1.0&q=80&w=1080",
    ),
  ];

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seenOnboarding', true);
    if (widget.onComplete != null) {
      widget.onComplete!();
    } else {
      Get.offAllNamed('/login'); // Navigasi ke login setelah onboarding
    }
  }

  void _nextSlide() {
    if (_currentSlide < _slides.length - 1) {
      setState(() => _currentSlide++);
    } else {
      _completeOnboarding();
    }
  }

  void _skip() {
    _completeOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_currentSlide];

    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Skip Button
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: _skip,
                    child: const Text(
                      "Lewati",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ),
                ),

                // Image & Icon
                Expanded(
                  child: Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.8,
                          height: MediaQuery.of(context).size.width * 0.8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 12,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: Image.network(
                              slide.image,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        // BackdropFilter & Icon
                        Positioned(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(40),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Container(
                                width: 80,
                                height: 80,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Colors.white24,
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                child: Icon(
                                  slide.icon,
                                  size: 40,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Title & Description
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      Text(
                        slide.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        slide.description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Dots Indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _slides.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: _currentSlide == index ? 32 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color:
                                  _currentSlide == index
                                      ? const Color(0xFFC8A951)
                                      : Colors.white30,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Next Button
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  child: ButtonWidget(
                    onPressed: _nextSlide,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _currentSlide < _slides.length - 1
                              ? "Selanjutnya"
                              : "Mulai Dirayah",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.chevron_right, size: 28),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Model internal slide
class _OnboardingSlide {
  final IconData icon;
  final String title;
  final String description;
  final String image;

  _OnboardingSlide({
    required this.icon,
    required this.title,
    required this.description,
    required this.image,
  });
}
