import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/donation_model.dart';
import '../api/donation_api.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DonationProvider with ChangeNotifier {
  late FirebaseDonationAPI firebaseService;
  late Stream<QuerySnapshot> _donationStream;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  DonationProvider() {
    firebaseService = FirebaseDonationAPI();
    fetchDonations();
  }

  // Getter for the donation stream
  Stream<QuerySnapshot> get donations => _donationStream;

  // Fetch donations from Firebase and notify listeners
  void fetchDonations() {
    _donationStream = firebaseService.getAllDonations();
    notifyListeners();
  }

  // Add a new donation to Firebase
  Future<String> addDonation(Donation donation) async {
    String message = await firebaseService.addDonation(donation.toJson());
    fetchDonations(); // Refresh the donation list after adding
    return message;
  }

  // Delete a donation from Firebase
  Future<void> updateDonation(String? id, String status) async {
    String message = await firebaseService.updateDonation(id, status);
    print(message);
    fetchDonations(); // Refresh the donation list after deleting
  }

  // Delete a donation from Firebase
  Future<void> deleteDonation(String id) async {
    String message = await firebaseService.deleteDonation(id);
    print(message);
    fetchDonations(); // Refresh the donation list after deleting
  }

  // Refetch the donations from Firebase
  void refetchDonations() {
    fetchDonations();
  }

  Future<QuerySnapshot<Map<String, dynamic>>> fetchUserDonations(String id) async {
    QuerySnapshot<Map<String, dynamic>> result = await firebaseService.fetchUserDonations(id);
    return result;
  }

  Future<QuerySnapshot<Map<String, dynamic>>> fetchDonationsforOrganization(String id) async {
    QuerySnapshot<Map<String, dynamic>> result = await firebaseService.fetchDonationsforOrganization(id);
    return result;
  }

  Future<QuerySnapshot<Map<String, dynamic>>> fetchDonationsByIds(List<String> ids) {
    return firebaseService.fetchDonationsByIds(ids);
  }
}