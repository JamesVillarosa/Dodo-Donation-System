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
}