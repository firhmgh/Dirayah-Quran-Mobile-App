import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/donation_model.dart';

class DonationService {
  final CollectionReference _donations =
      FirebaseFirestore.instance.collection('donations');

  Future<void> addDonation(DonationModel donation) async {
    await _donations.doc(donation.id.toString()).set(donation.toJson());
  }

  Future<List<DonationModel>> getDonations() async {
    final snapshot = await _donations.orderBy('date', descending: true).get();
    return snapshot.docs
        .map((doc) => DonationModel.fromJson(doc.data() as Map<String, dynamic>))
        .toList();
  }
}
