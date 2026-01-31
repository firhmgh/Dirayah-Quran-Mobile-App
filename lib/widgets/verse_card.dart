import 'package:flutter/material.dart';

class VerseCard extends StatelessWidget {
  final String surah;
  final int verse;
  final String arabic;
  final String translation;
  final VoidCallback onTap;

  const VerseCard({
    super.key,
    required this.surah,
    required this.verse,
    required this.arabic,
    required this.translation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(top: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.menu_book, color: Color(0xFF009688), size: 18),
                const SizedBox(width: 6),
                Text("$surah:$verse",
                    style: const TextStyle(
                        color: Color(0xFF009688),
                        fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              arabic,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 20,
                fontFamily: 'ScheherazadeNew',
              ),
            ),
            const SizedBox(height: 6),
            Text(translation,
                style: const TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 8),
            TextButton(
              onPressed: onTap,
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFFE0F2F1),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                "Baca Lengkap",
                style: TextStyle(
                    color: Color(0xFF00796B),
                    fontWeight: FontWeight.w500,
                    fontSize: 12),
              ),
            )
          ],
        ),
      ),
    );
  }
}
