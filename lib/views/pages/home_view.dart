import 'package:flutter/material.dart';
import '../dashboard/dashboard_view.dart';
import '../donation/donation_view.dart';
import '../quran/quran_view.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  // Fungsi untuk membuka halaman Donasi
  void _openDonation(BuildContext context) {
    Get.to(() => const DonationView());
  }

  // Fungsi untuk membuka halaman Al-Qur'an
  void _openQuran(BuildContext context) {
    Get.to(() => const QuranView());
  }

  @override
  Widget build(BuildContext context) {
    return DashboardView(
      userName: "Maghfirah Firah",
      onOpenDonation: () => _openDonation(context),
      onOpenQuran: () => _openQuran(context),
    );
  }
}
