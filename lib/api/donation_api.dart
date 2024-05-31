import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseDonationAPI {
  static final FirebaseFirestore db = FirebaseFirestore.instance;

  Future<String> addDonation(Map<String, dynamic> donation) async {
    try {
      await db.collection("donations").add(donation);
      return "Successfully added donation!";
    } on FirebaseException catch (e) {
      return "Failed with error '${e.code}: ${e.message}'";
    }
  }

  Future<String> updateDonation(String? id, String status) async {
    try {
      Map<String, dynamic> data = {"status": status};
        
      await db.collection("donations").doc(id).update(data);
      return "Successfully updated donation!";
    } on FirebaseException catch (e) {
      return "Failed with error '${e.code}: ${e.message}'";
    }
  }

  Stream<QuerySnapshot> getAllDonations() {
    return db.collection("donations").snapshots();
  }

  Future<String> deleteDonation(String id) async {
    try {
      await db.collection("donations").doc(id).delete();
      return "Successfully deleted donation!";
    } on FirebaseException catch (e) {
      return "Failed with error '${e.code}: ${e.message}'";
    }
  }

  Future<QuerySnapshot<Map<String, dynamic>>> fetchUserDonations(String id) {
    return db.collection('donations').where('source', isEqualTo: id).get();
  }

  Future<QuerySnapshot<Map<String, dynamic>>> fetchDonationsforOrganization(String id) {
    return db.collection('donations').where('target', isEqualTo: id).get();
  }

  Future<QuerySnapshot<Map<String, dynamic>>> fetchDonationsByIds(List<String> ids) {
    return db.collection('donations').where('__name__', whereIn: ids).get();
  }
}