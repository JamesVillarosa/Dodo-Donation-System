import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/api/donation_drive_api.dart';
import 'package:cmsc_23_project/models/donation_drive.dart';
import 'package:flutter/material.dart';

class DonationDriveProvider with ChangeNotifier {
  late DonationDriveApi donationDriveApi;
  late Stream<QuerySnapshot> _donationDrivesStream;

  DonationDrive? _donationDriveViewedByOrg;

  DonationDriveProvider() {
    donationDriveApi = DonationDriveApi();
    fetchDonationDrives();
  }

  Stream<QuerySnapshot> get donationDrives => _donationDrivesStream;
  DonationDrive? get donationDriveViewedByOrg => _donationDriveViewedByOrg;

  void setViewedDonationDrive(DonationDrive donationDrive) {
    _donationDriveViewedByOrg = donationDrive;
    notifyListeners();
  }

  void fetchDonationDrives() {
    _donationDrivesStream = donationDriveApi.fetchDonationDrives();
    notifyListeners();
  }

  Future<QuerySnapshot<Map<String, dynamic>>> fetchDonationDrivesByOrganizationId(String id) {
    return donationDriveApi.fetchDonationDrivesByOrganizationId(id);
  }

  Future<bool> addDonationDrive(DonationDrive donationDrive) async {
    bool result = await donationDriveApi.addDonationDrive(donationDrive);
    notifyListeners();
    return result;
  }

  Future<bool> addDonationToDrive(String? driveID, String? donationID) async {
    bool result = await donationDriveApi.addDonationToDrive(driveID!, donationID!);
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
  
  Future<QuerySnapshot<Map<String, dynamic>>> fetchDonationDriveByOrgId(String id) async {
    QuerySnapshot<Map<String, dynamic>> result = await donationDriveApi.fetchDonationDriveByOrgId(id);
    return result;
  }

}