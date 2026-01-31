import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../helpers/currency_helper.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../models/donation_model.dart';
import '../../services/donation_service.dart';
import '../../widgets/ui/card.dart';
import '../../widgets/ui/badge.dart' as custom_badge;

class DonationHistoryView extends StatefulWidget {
  final VoidCallback onBack;
  const DonationHistoryView({super.key, required this.onBack});

  @override
  State<DonationHistoryView> createState() => _DonationHistoryViewState();
}

class _DonationHistoryViewState extends State<DonationHistoryView> {
  List<DonationModel> history = [];
  int totalDonation = 0;

  final Map<String, String> methodLabels = {
    'ewallet': 'E-Wallet',
    'bank': 'Transfer Bank',
    'card': 'Kartu Kredit',
  };

  @override
  void initState() {
    super.initState();
    _loadDonationHistory();
  }

  void _loadDonationHistory() async {
    final service = DonationService();
    final loadedHistory = await service.getDonations() ?? [];

    setState(() {
      history = loadedHistory;
      totalDonation = history
          .where((h) => h.status == 'success')
          .fold(0, (sum, h) => sum + h.amount);
    });
  }

  String formatDate(DateTime date) {
    return DateFormat('d MMMM y, HH:mm', 'id_ID').format(date);
  }

  Icon getStatusIcon(String status) {
    switch (status) {
      case 'success':
        return const Icon(
          LucideIcons.checkCircle2,
          color: Colors.green,
          size: 24,
        );
      case 'pending':
        return const Icon(LucideIcons.clock, color: Colors.amber, size: 24);
      case 'failed':
        return const Icon(LucideIcons.xCircle, color: Colors.red, size: 24);
      default:
        return const Icon(LucideIcons.helpCircle, size: 24);
    }
  }

  String getStatusLabel(String status) {
    switch (status) {
      case 'success':
        return 'Berhasil';
      case 'pending':
        return 'Pending';
      case 'failed':
        return 'Gagal';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Header & Summary
            Container(
              padding: const EdgeInsets.only(
                top: 40,
                left: 20,
                right: 20,
                bottom: 20,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF009688), Color(0xFF00796B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          LucideIcons.chevronLeft,
                          color: Colors.white,
                          size: 28,
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withOpacity(0.2),
                          shape: const CircleBorder(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Riwayat Donasi',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  AppCard(
                    color: Colors.white24,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: CardContent(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              LucideIcons.trendingUp,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Total Donasi',
                                  style: TextStyle(color: Colors.white70),
                                ),
                                Text(
                                  formatRupiah(
                                    totalDonation > 0 ? totalDonation : 0,
                                  ),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          custom_badge.Badge(
                            text: '${history.length} transaksi',
                            customColor: Colors.white24,
                            textStyle: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Body
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child:
                    history.isEmpty
                        ? const SizedBox(
                          width: double.infinity,
                          child: AppCard(
                            child: CardContent(
                              padding: EdgeInsets.all(32),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    LucideIcons.calendar,
                                    size: 64,
                                    color: Colors.grey,
                                  ),
                                  SizedBox(height: 12),
                                  Text(
                                    'Belum Ada Riwayat',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Riwayat donasi Anda akan muncul di sini',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                        : Column(
                          children:
                              history.map((record) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: AppCard(
                                    child: CardContent(
                                      padding: const EdgeInsets.all(16),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 48,
                                            height: 48,
                                            decoration: BoxDecoration(
                                              color: Colors.teal.shade50,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: getStatusIcon(record.status),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      formatRupiah(
                                                        record.amount,
                                                      ),
                                                      style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 16,
                                                      ),
                                                    ),
                                                    custom_badge.Badge(
                                                      text: getStatusLabel(
                                                        record.status,
                                                      ),
                                                      customColor:
                                                          record.status ==
                                                                  'success'
                                                              ? Colors
                                                                  .green
                                                                  .shade100
                                                              : record.status ==
                                                                  'pending'
                                                              ? Colors
                                                                  .yellow
                                                                  .shade100
                                                              : Colors
                                                                  .red
                                                                  .shade100,
                                                      textStyle: TextStyle(
                                                        color:
                                                            record.status ==
                                                                    'success'
                                                                ? Colors
                                                                    .green
                                                                    .shade700
                                                                : record.status ==
                                                                    'pending'
                                                                ? Colors
                                                                    .orange
                                                                    .shade700
                                                                : Colors
                                                                    .red
                                                                    .shade700,
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  methodLabels[record.method] ??
                                                      record.method,
                                                  style: TextStyle(
                                                    color: Colors.grey[600],
                                                  ),
                                                ),
                                                const SizedBox(height: 2),
                                                Text(
                                                  formatDate(record.date),
                                                  style: TextStyle(
                                                    color: Colors.grey[500],
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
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
            ),
          ],
        ),
      ),
    );
  }
}
