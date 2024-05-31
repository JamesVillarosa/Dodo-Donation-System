import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/models/donation_drive.dart';

class DonationDriveApi {
  final db = FirebaseFirestore.instance;

  Stream<QuerySnapshot> fetchDonationDrives() {
    return db.collection('donationDrives').snapshots();
  }

  Future<QuerySnapshot<Map<String, dynamic>>> fetchDonationDrivesByOrganizationId(String id) {
    return db.collection('donationDrives').where('organization', isEqualTo: id).get();
  }

  Future<bool> addDonationDrive(DonationDrive donationDrive) async {
    try {
      await db.collection('donationDrives').add(donationDrive.toMap());
      return true;
    } on FirebaseException {
      return false;
    }
  }

  Future<bool> editDonationDrive(DonationDrive donationDrive) async {
    try {
      await db.collection('donationDrives').doc(donationDrive.id).update(donationDrive.toMap());
      return true;
    } on FirebaseException {
      return false;
    }
  }

  Future<bool> deleteDonationDrive(DonationDrive donationDrive) async {
    try {
      await db.collection('donationDrives').doc(donationDrive.id).delete();
      return true;
    } on FirebaseException {
      return false;
    }
  }

  Future<bool> addDonationToDrive(String driveID, String donationID) async {
    try {
      await db.collection('donationDrives').doc(driveID).update({
        'donationsId': FieldValue.arrayUnion([donationID])
      });
      return true;
    } on FirebaseException catch (e) {
      print('Error adding donation to drive: $e');
      return false;
    }
  }

  Future<QuerySnapshot<Map<String, dynamic>>> fetchDonationDriveByOrgId(String id) {
    return db.collection('donationDrives').where('organization', isEqualTo: id).get();
  }

  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> fetchUserDonationDrives(List<String> ids) async {
    List<QueryDocumentSnapshot<Map<String, dynamic>>> allDocs = [];

    for (String id in ids) {
      QuerySnapshot<Map<String, dynamic>> result = await db.collection('donationDrives')
          .where('donationsId', arrayContains: id)
          .get();

      allDocs.addAll(result.docs);
    }

    // Remove duplicate documents
    final uniqueDocs = {for (var doc in allDocs) doc.id: doc}.values.toList();

    return uniqueDocs;
  }
}