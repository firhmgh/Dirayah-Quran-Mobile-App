import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/utils/color_utils.dart';

/// Jenis varian alert: default dan destructive
enum AlertVariant { defaultVariant, destructive }

/// Widget utama Alert — versi Flutter dari komponen React ShadCN
class Alert extends StatelessWidget {
  final AlertVariant variant;
  final Widget? icon;
  final String? title;
  final String? description;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final BorderRadiusGeometry borderRadius;

  const Alert({
    super.key,
    this.variant = AlertVariant.defaultVariant,
    this.icon,
    this.title,
    this.description,
    this.padding = const EdgeInsets.all(16),
    this.margin = const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
  });

  /// 🎨 Warna latar belakang berdasarkan varian alert
  Color get backgroundColor {
    switch (variant) {
      case AlertVariant.destructive:
        // Gunakan warna merah lembut dengan sedikit transparansi
        return AppColors.destructive.withOpacity(0.1);
      case AlertVariant.defaultVariant:
      default:
        return AppColors.cardLight; // putih untuk mode normal
    }
  }

  /// 🩸 Warna teks utama berdasarkan varian
  Color get textColor {
    switch (variant) {
      case AlertVariant.destructive:
        return AppColors.destructive;
      case AlertVariant.defaultVariant:
      default:
        return AppColors.textDark;
    }
  }

  /// 🔘 Warna border (agar serasi dengan mode terang/gelap)
  Color get borderColor {
    switch (variant) {
      case AlertVariant.destructive:
        return AppColors.destructive.withOpacity(0.3);
      case AlertVariant.defaultVariant:
      default:
        return AppColors.borderLight;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: borderRadius,
        border: Border.all(color: borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null)
            Padding(
              padding: const EdgeInsets.only(right: 12.0, top: 2),
              child: IconTheme(
                data: IconThemeData(
                  color: textColor,
                  size: 20,
                ),
                child: icon!,
              ),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null && title!.isNotEmpty)
                  Text(
                    title!,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: textColor,
                    ),
                  ),
                if (description != null && description!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    description!,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      height: 1.4,
                      color: textColor.withOpacity(0.8),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
