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
    _auth.authStateChanges().listen((user) {
      // Fetch user-related donations whenever the auth state changes
      fetchDonationInfo(user);
    });
  }

  // Getter for the donation stream
  Stream<QuerySnapshot> get donations => _donationStream;

  // Fetch donations from Firebase and notify listeners
  void fetchDonations() {
    _donationStream = firebaseService.getAllDonations();
    notifyListeners();
  }

  // Add a new donation to Firebase
  Future<void> addDonation(Donation donation) async {
    String message = await firebaseService.addDonation(donation.toJson());
    print(message);
    fetchDonations(); // Refresh the donation list after adding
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

  // Fetch donation info using Firebase Authentication
  Future<void> fetchDonationInfo(User? user) async {
    if (user != null) {
      // Get the email of the logged-in user
      String email = user.email!;
      print('Logged-in user email: $email');
      // You can perform additional actions here, such as fetching user-related donations from Firestore
    }
  }
}