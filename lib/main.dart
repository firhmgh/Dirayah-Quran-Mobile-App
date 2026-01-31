import 'package:dirayah_quran/services/audio/audio_manager.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'controllers/ibadah_controller.dart';
import 'firebase_options.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/theme.dart';
import 'controllers/quran_controller.dart';
import 'controllers/user_controller.dart';
import 'views/onboarding/onboarding_view.dart';
import 'views/auth/login_view.dart';
import 'views/main_navigation.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Pakai emulator Firestore (opsional)
  FirebaseFirestore.instance.useFirestoreEmulator('127.0.0.1', 8080);

  // Locale
  await initializeDateFormatting('id_ID', null);

  // Controller global
  final userController = Get.put(UserController());
  await userController.loadCurrentUser();

  runApp(const DirayahApp());
}

class DirayahApp extends StatelessWidget {
  const DirayahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => QuranController()..loadSurahs()),
        ChangeNotifierProvider(create: (_) => UserController()),
        ChangeNotifierProvider(create: (_) => AudioManager()),
        ChangeNotifierProvider(create: (_) => IbadahController()),
      ],
      child: GetMaterialApp(
        title: "Dirayah Qur'an",
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        initialRoute: '/onboarding',
        getPages: [
          GetPage(
            name: '/onboarding',
            page:
                () =>
                    OnboardingView(onComplete: () => Get.offAllNamed('/login')),
          ),
          GetPage(name: '/login', page: () => const LoginView()),
          GetPage(
            name: '/dashboard_view',
            page: () => const MainNavigation(initialTab: 'home'),
          ),
          GetPage(
            name: '/quran_view',
            page: () => const MainNavigation(initialTab: 'quran'),
          ),
          GetPage(
            name: '/quran_view/ayat_detail_view',
            page: () => const MainNavigation(initialTab: 'ayat_detail'),
          ),
          GetPage(
            name: '/ai_view',
            page: () => const MainNavigation(initialTab: 'ai'),
          ),
          GetPage(
            name: '/ibadah_view',
            page: () => const MainNavigation(initialTab: 'ibadah'),
          ),
          GetPage(
            name: '/profile_view',
            page: () => const MainNavigation(initialTab: 'profile'),
          ),
          GetPage(
            name: '/donation_view',
            page: () => const MainNavigation(initialTab: 'donation'),
          ),
          GetPage(
            name: '/donation_view/donation_history_view',
            page: () => const MainNavigation(initialTab: 'donation_history'),
          ),
        ],
      ),
    );
  }
}
