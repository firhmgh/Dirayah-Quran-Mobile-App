import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/ayat_model.dart';
import '../models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Save last read
  Future<void> saveLastRead(Ayat ayat) async {
    await _db
        .collection('users')
        .doc('current_user')
        .collection('last_read')
        .doc('current')
        .set(ayat.toMap());
  }

  // Add bookmark
  Future<void> addBookmark(Ayat ayat) async {
    await _db
        .collection('users')
        .doc('current_user')
        .collection('bookmarks')
        .doc('${ayat.surahNumber}_${ayat.number}')
        .set(ayat.toMap());
  }

  // Remove bookmark
  Future<void> removeBookmark(Ayat ayat) async {
    await _db
        .collection('users')
        .doc('current_user')
        .collection('bookmarks')
        .doc('${ayat.surahNumber}_${ayat.number}')
        .delete();
  }

  // Fetch bookmarks
  Future<List<Ayat>> fetchBookmarks() async {
    final snapshot =
        await _db
            .collection('users')
            .doc('current_user')
            .collection('bookmarks')
            .get();
    return snapshot.docs
        .map((doc) => Ayat.fromMap(doc.data(), doc.data()['surahNumber'] ?? 1))
        .toList();
  }

  // Stream bookmarks
  Stream<QuerySnapshot<Map<String, dynamic>>> getBookmarksStream() {
    return _db
        .collection('users')
        .doc('current_user')
        .collection('bookmarks')
        .snapshots();
  }

  // Update tilawah stats
  Future<void> updateTilawah(int juzNumber, int ayatRead) async {
    await _db
        .collection('users')
        .doc('current_user')
        .collection('tilawah_stats')
        .doc('$juzNumber')
        .set({'ayat_read': ayatRead}, SetOptions(merge: true));
  }

  // Add donation
  Future<void> addDonation(String trxId, int amount) async {
    await _db.collection('donations').doc(trxId).set({
      'amount': amount,
      'date': FieldValue.serverTimestamp(),
      'userId': 'current_user',
    });
  }

  // Save or update basic user profile
  Future<void> saveUserProfile(UserModel user) async {
    await _db.collection('users').doc(user.uid).set({
      'name': user.name,
      'email': user.email,
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
