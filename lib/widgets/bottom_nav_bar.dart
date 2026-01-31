import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// 🌙 Bottom Navigation Bar ala Dirayah Qur'an
class BottomNavBar extends StatelessWidget {
  final String activeTab;
  final Function(String) onTabChange;

  const BottomNavBar({
    super.key,
    required this.activeTab,
    required this.onTabChange,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> tabs = [
      {'id': 'home', 'label': 'Beranda', 'icon': LucideIcons.home},
      {'id': 'quran', 'label': 'Al-Qur\'an', 'icon': LucideIcons.bookOpen},
      {'id': 'ai', 'label': 'AI Dirayah', 'icon': LucideIcons.sparkles},
      {'id': 'ibadah', 'label': 'Ibadah', 'icon': LucideIcons.heart},
      {'id': 'profile', 'label': 'Profil', 'icon': LucideIcons.user},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        border: const Border(
          top: BorderSide(color: Color(0xFFE0E0E0), width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: SizedBox(
            height: 80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children:
                  tabs.map((tab) {
                    final String id = tab['id'] as String;
                    final String label = tab['label'] as String;
                    final IconData iconData = tab['icon'] as IconData;
                    final bool isActive = activeTab == id;

                    return GestureDetector(
                      onTap: () => onTabChange(id),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        width: 70,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              height: isActive ? 48 : 40,
                              width: isActive ? 48 : 40,
                              decoration: BoxDecoration(
                                color:
                                    isActive
                                        ? const Color(0xFF009688)
                                        : Colors.transparent,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow:
                                    isActive
                                        ? [
                                          BoxShadow(
                                            color: const Color(
                                              0xFF009688,
                                            ).withValues(alpha: 0.4),
                                            blurRadius: 10,
                                            offset: const Offset(0, 3),
                                          ),
                                        ]
                                        : [],
                              ),
                              child: Icon(
                                iconData,
                                color:
                                    isActive
                                        ? Colors.white
                                        : const Color(0xFF6B7280),
                                size: isActive ? 24 : 22,
                              ),
                            ),
                            const SizedBox(height: 4),
                            AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 200),
                              style: TextStyle(
                                fontSize: 12,
                                color:
                                    isActive
                                        ? const Color(0xFF009688)
                                        : const Color(0xFF6B7280),
                                fontWeight:
                                    isActive
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                              ),
                              child: Text(label),
                            ),
                            if (isActive)
                              Container(
                                margin: const EdgeInsets.only(top: 3),
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF009688),
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
