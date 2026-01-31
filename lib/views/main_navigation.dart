import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/user_controller.dart';
import '../widgets/bottom_nav_bar.dart';

// Import halaman
import 'dashboard/dashboard_view.dart';
import 'quran/quran_view.dart';
import 'quran/ayat_detail_view.dart';
import 'pages/ai_search_view.dart';
import 'pages/ibadah_view.dart';
import 'profile/profile_view.dart';
import 'donation/donation_view.dart';
import 'donation/donation_history_view.dart';

class MainNavigation extends StatefulWidget {
  final String? initialTab;

  const MainNavigation({super.key, this.initialTab});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  String _activeTab = 'home';
  late final UserController userController;

  @override
  void initState() {
    super.initState();
    userController = Get.find<UserController>();
    userController.loadCurrentUser();

    // Jika initialTab disediakan lewat route
    if (widget.initialTab != null && widget.initialTab!.isNotEmpty) {
      final allowed = [
        'home',
        'quran',
        'ai',
        'ibadah',
        'profile',
        'donation',
        'donation_history',
        'ayat_detail',
      ];
      if (allowed.contains(widget.initialTab)) {
        _activeTab = widget.initialTab!;
      }
    }
  }

  Widget _getPage(String tabId) {
    switch (tabId) {
      case 'home':
        return DashboardView(
          userName: userController.currentUser?.name ?? 'Pengguna',
          onOpenDonation: () => _setActiveTab('donation'),
          onOpenQuran: () => _setActiveTab('quran'),
        );
      case 'quran':
        return const QuranView();
      case 'ayat_detail':
        final args = Get.arguments as Map<String, dynamic>? ?? {};
        final surahNumber = args['surahNumber'] ?? 1;
        final surahName = args['surahName'] ?? 'Surah';
        final surahArabName = args['surahArabName'] ?? '';
        final ayatCount = args['ayatCount'] ?? 0;

        return AyatDetailView(
          surahNumber: surahNumber,
          surahName: surahName,
          surahArabName: surahArabName,
          ayatCount: ayatCount,
          onBack: () => _setActiveTab('quran'),
        );
      case 'ai':
        return AISearchView(
          onOpenQuran: () => _setActiveTab('quran'),
          onOpenChatAI: () {},
        );
      case 'ibadah':
        return const IbadahView();
      case 'profile':
        return ProfileView(
          key: const ValueKey('profile'),
          userName: userController.currentUser?.name ?? 'Pengguna',
          userEmail: userController.currentUser?.email ?? 'Tidak diketahui',
          onLogout: () async {
            await userController.signOut();
            Get.offAllNamed('/onboarding');
          },
        );
      case 'donation':
        return DonationView(onBack: () => _setActiveTab('home'));
      case 'donation_history':
        return DonationHistoryView(onBack: () => _setActiveTab('donation'));
      default:
        return DashboardView(
          userName: userController.currentUser?.name ?? 'Pengguna',
          onOpenDonation: () => _setActiveTab('donation'),
          onOpenQuran: () => _setActiveTab('quran'),
        );
    }
  }

  void _setActiveTab(String tabId, {Map<String, dynamic>? args}) {
    setState(() {
      _activeTab = tabId;
    });

    // Map tab id -> route name
    final routeMap = {
      'home': '/dashboard_view',
      'quran': '/quran_view',
      'ayat_detail': '/quran_view/ayat_detail_view',
      'ai': '/ai_view',
      'ibadah': '/ibadah_view',
      'profile': '/profile_view',
      'donation': '/donation_view',
      'donation_history': '/donation_view/donation_history_view',
    };

    final targetRoute = routeMap[tabId];
    if (targetRoute != null) {
      if (args != null) {
        Get.offNamed(targetRoute, arguments: args);
      } else {
        Get.offNamed(targetRoute);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: _getPage(_activeTab),
      ),
      bottomNavigationBar: BottomNavBar(
        activeTab: _activeTab,
        onTabChange: _setActiveTab,
      ),
    );
  }
}
