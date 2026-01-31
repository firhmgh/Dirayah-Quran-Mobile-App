import 'package:flutter/material.dart';
import '../models/ayat_model.dart';
import '../services/firestore_service.dart';

class BookmarkController with ChangeNotifier {
  final FirestoreService _firestore = FirestoreService();
  List<Ayat> bookmarks = [];

  /// Load bookmarks dari Firestore
  Future<void> loadBookmarks() async {
    bookmarks = await _firestore.fetchBookmarks();
    notifyListeners();
  }

  /// Tambah bookmark baru
  Future<void> addBookmark(Ayat ayat) async {
    await _firestore.addBookmark(ayat);
    bookmarks.add(ayat);
    notifyListeners();
  }

  /// Hapus bookmark
  Future<void> removeBookmark(Ayat ayat) async {
    await _firestore.removeBookmark(ayat);
    bookmarks.removeWhere((b) => b.number == ayat.number && b.surahNumber == ayat.surahNumber);
    notifyListeners();
  }
}
