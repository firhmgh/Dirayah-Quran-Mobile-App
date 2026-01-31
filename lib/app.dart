import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme.dart';
import 'controllers/quran_controller.dart';
import 'views/dashboard/dashboard_view.dart';

/// 🌙 Dirayah Qur'an App
class DirayahQuranApp extends StatelessWidget {
  const DirayahQuranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => QuranController()..loadSurahs(),
        ),
      ],
      child: MaterialApp(
        title: "Dirayah Qur'an",
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme, 
        darkTheme: AppTheme.darkTheme, 
        themeMode: ThemeMode.system,
        home: DashboardView(
          onOpenDonation: () {
            // Contoh: navigasi ke DonationView
            Navigator.pushNamed(context, '/donation');
          },
          onOpenQuran: () {
            // Contoh: navigasi ke QuranView
            Navigator.pushNamed(context, '/quran');
          },
        ),
      ),
    );
  }
}
