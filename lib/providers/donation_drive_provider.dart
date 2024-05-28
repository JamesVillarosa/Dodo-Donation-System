import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/api/donation_drive_api.dart';
import 'package:cmsc_23_project/models/donation_drive.dart';
import 'package:flutter/material.dart';

class DonationDriveProvider with ChangeNotifier {
  late DonationDriveApi donationDriveApi;
  late Stream<QuerySnapshot> _donationDrivesStream;

  DonationDriveProvider() {
    donationDriveApi = DonationDriveApi();
    fetchDonationDrives();
  }

  Stream<QuerySnapshot> get donationDrives => _donationDrivesStream;

  void fetchDonationDrives() {
    _donationDrivesStream = donationDriveApi.fetchDonationDrives();
    notifyListeners();
  }

  Future<bool> addDonationDrive(DonationDrive donationDrive) async {
    bool result = await donationDriveApi.addDonationDrive(donationDrive);
    notifyListeners();
    return result;
  }

  Future<bool> editDonationDrive(DonationDrive donationDrive) async {
    bool result = await donationDriveApi.editDonationDrive(donationDrive);
    notifyListeners();
    return result;
  }

  Future<bool> deleteDonationDrive(DonationDrive donationDrive) async {
    bool result = await donationDriveApi.deleteDonationDrive(donationDrive);
    notifyListeners();
    return result;
  }

  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> fetchUserDonationDrives(List<String> ids) async {
    return await donationDriveApi.fetchUserDonationDrives(ids);
  }
}