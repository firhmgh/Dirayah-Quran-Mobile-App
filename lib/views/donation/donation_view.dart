import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../helpers/currency_helper.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../services/donation_service.dart';
import '../../models/donation_model.dart';
import '../../widgets/ui/button.dart';
import '../../widgets/ui/card.dart';
import '../../widgets/ui/label.dart';

class DonationView extends StatefulWidget {
  final VoidCallback? onBack;
  const DonationView({super.key, this.onBack});

  @override
  State<DonationView> createState() => _DonationViewState();
}

class _DonationViewState extends State<DonationView> {
  final List<int> donationAmounts = [10000, 25000, 50000, 100000];
  final List<Map<String, dynamic>> paymentMethods = [
    {'id': 'ewallet', 'label': 'E-Wallet', 'icon': LucideIcons.wallet},
    {'id': 'bank', 'label': 'Transfer Bank', 'icon': LucideIcons.building2},
    {'id': 'card', 'label': 'Kartu Kredit', 'icon': LucideIcons.creditCard},
  ];

  String amount = '';
  String customAmount = '';
  String paymentMethod = 'ewallet';
  bool isProcessing = false;
  int totalDonation = 0;

  final TextEditingController _customAmountController = TextEditingController();
  final DonationService donationService = DonationService();

  @override
  void initState() {
    super.initState();
    _loadTotalDonation();
  }

  @override
  void dispose() {
    _customAmountController.dispose();
    super.dispose();
  }

  Future<void> _loadTotalDonation() async {
    try {
      final donations = await donationService.getDonations();

      // Jika koleksi kosong, total = 0
      final total =
          donations.isEmpty
              ? 0
              : donations.fold<int>(0, (sum, d) => sum + d.amount);

      if (mounted) {
        setState(() {
          totalDonation = total;
        });
      }
    } catch (e) {
      debugPrint('Gagal memuat total donasi: $e');

      // Jika error, tetap tampilkan Rp 0 agar tidak crash
      if (mounted) {
        setState(() {
          totalDonation = 0;
        });
      }
    }
  }

  void handleQuickAmount(int value) {
    setState(() {
      amount = value.toString();
      customAmount = value.toString();
      _customAmountController.text = value.toString();
    });
  }

  Future<void> handleDonate() async {
    final finalAmountStr = customAmount.isNotEmpty ? customAmount : amount;
    if (finalAmountStr.isEmpty ||
        int.tryParse(finalAmountStr) == null ||
        int.parse(finalAmountStr) < 5000) {
      Get.snackbar(
        'Error',
        'Minimal donasi Rp 5.000',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
      return;
    }

    setState(() => isProcessing = true);
    await Future.delayed(const Duration(seconds: 1));

    final donation = DonationModel(
      id: DateTime.now().millisecondsSinceEpoch,
      amount: int.parse(finalAmountStr),
      date: DateTime.now(),
      method: paymentMethod,
      status: 'success',
    );

    await donationService.addDonation(donation);

    setState(() {
      isProcessing = false;
      totalDonation += int.parse(finalAmountStr);
      amount = '';
      customAmount = '';
      _customAmountController.clear();
      paymentMethod = 'ewallet';
    });

    Get.snackbar(
      'Berhasil',
      'Jazakallah khairan! Donasi Anda telah diterima 🤲',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.withOpacity(0.8),
      colorText: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF009688), Color(0xFF00796B)],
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
                  Row(
                    children: [
                      IconButton(
                        onPressed:
                            widget.onBack ??
                            () => Get.offNamed('/dashboard_view'),
                        icon: const Icon(
                          Icons.chevron_left,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Donasi',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Berbagi kebaikan untuk sesama',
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
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          LucideIcons.heart,
                          color: Color(0xFFFFC107),
                          size: 26,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Total Donasi Anda',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                formatRupiah(
                                  totalDonation > 0 ? totalDonation : 0,
                                ),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap:
                              () => Get.offNamed(
                                '/donation_view/donation_history_view',
                              ),
                          child: const Text(
                            'Riwayat',
                            style: TextStyle(
                              color: Color(0xFFFFC107),
                              fontSize: 14,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ISI KONTEN
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Pilihan nominal cepat
                    AppCard(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Label(text: 'Pilih Nominal'),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children:
                                  donationAmounts.map((val) {
                                    final selected =
                                        (amount == val.toString()) &&
                                        customAmount == val.toString();
                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          // Simpan nilai nominal
                                          amount = val.toString();
                                          customAmount = val.toString();

                                          // Format ke Rupiah dan tampilkan ke TextField
                                          final formatted = formatRupiah(val);
                                          _customAmountController
                                            ..text = formatted
                                            ..selection =
                                                TextSelection.collapsed(
                                                  offset: formatted.length,
                                                );
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 14,
                                          horizontal: 20,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          border: Border.all(
                                            color:
                                                selected
                                                    ? const Color(0xFF009688)
                                                    : const Color(0xFFE0E0E0),
                                          ),
                                          color:
                                              selected
                                                  ? const Color(
                                                    0xFF009688,
                                                  ).withOpacity(0.1)
                                                  : Colors.transparent,
                                        ),
                                        child: Text(
                                          formatRupiah(val),
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Custom nominal
                    AppCard(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Label(text: 'Nominal Lainnya'),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Text(
                                  'Rp',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    controller: _customAmountController,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    decoration: const InputDecoration(
                                      hintText: 'Masukkan nominal',
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(12),
                                        ),
                                      ),
                                    ),
                                    onChanged: (val) {
                                      // Hapus semua karakter non-digit
                                      final numeric = val.replaceAll(
                                        RegExp(r'[^0-9]'),
                                        '',
                                      );

                                      if (numeric.isEmpty) {
                                        _customAmountController.clear();
                                        customAmount = '';
                                        return;
                                      }

                                      // Konversi ke angka
                                      final amountValue = int.parse(numeric);

                                      // Format ke Rupiah menggunakan helper
                                      final formatted = formatRupiah(
                                        amountValue,
                                      );

                                      // Update teks di field tanpa memicu onChanged lagi
                                      _customAmountController
                                        ..text = formatted
                                        ..selection = TextSelection.collapsed(
                                          offset: formatted.length,
                                        );

                                      setState(() {
                                        customAmount = numeric;
                                        amount = ''; // reset pilihan cepat
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Minimal donasi Rp 5.000',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Metode pembayaran
                    AppCard(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Label(text: 'Metode Pembayaran'),
                            const SizedBox(height: 8),
                            Column(
                              children:
                                  paymentMethods.map((method) {
                                    final selected =
                                        paymentMethod == method['id'];
                                    return GestureDetector(
                                      onTap:
                                          () => setState(
                                            () => paymentMethod = method['id'],
                                          ),
                                      child: Container(
                                        padding: const EdgeInsets.all(14),
                                        margin: const EdgeInsets.only(
                                          bottom: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          border: Border.all(
                                            color:
                                                selected
                                                    ? const Color(0xFF009688)
                                                    : const Color(0xFFE0E0E0),
                                          ),
                                          color:
                                              selected
                                                  ? const Color(
                                                    0xFF009688,
                                                  ).withOpacity(0.1)
                                                  : Colors.transparent,
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              method['icon'],
                                              size: 20,
                                              color: const Color(0xFF009688),
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: Text(
                                                method['label'],
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                            Radio<String>(
                                              value: method['id'],
                                              groupValue: paymentMethod,
                                              onChanged:
                                                  (val) => setState(
                                                    () => paymentMethod = val!,
                                                  ),
                                              activeColor: const Color(
                                                0xFF009688,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Tujuan donasi
                    AppCard(
                      color: const Color(0xFF009688).withOpacity(0.05),
                      child: const Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ke Mana Donasi Anda?',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  LucideIcons.checkCircle2,
                                  color: Color(0xFF009688),
                                  size: 16,
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Untuk mendukung kegiatan sosial dan dakwah di berbagai daerah terpencil.',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 6),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  LucideIcons.checkCircle2,
                                  color: Color(0xFF009688),
                                  size: 16,
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Sebagian digunakan untuk pengembangan aplikasi Dirayah Qur\'an.',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 6),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  LucideIcons.checkCircle2,
                                  color: Color(0xFF009688),
                                  size: 16,
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Memberikan beasiswa bagi santri dan penghafal Al-Qur\'an.',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Tombol Donasi
                    ButtonWidget(
                      width: double.infinity,
                      onPressed: isProcessing ? null : handleDonate,
                      child: Text(
                        isProcessing
                            ? 'Memproses...'
                            : customAmount.isNotEmpty
                            ? 'Donasi ${formatRupiah(int.parse(customAmount))}'
                            : amount.isNotEmpty
                            ? 'Donasi ${formatRupiah(int.parse(amount))}'
                            : 'Donasi Sekarang',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
