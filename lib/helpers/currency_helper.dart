import 'package:intl/intl.dart';

/// Helper untuk memformat angka menjadi format Rupiah.
/// Contoh: formatRupiah(12500) -> "Rp 12.500"
String formatRupiah(num amount) {
  final formatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );
  return formatter.format(amount);
}
