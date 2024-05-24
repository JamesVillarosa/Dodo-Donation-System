import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../api/user_api.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserProvider with ChangeNotifier {
  late FirebaseUserAPI firebaseService;
  late Stream<QuerySnapshot> _userStream;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  UserProvider() {
    firebaseService = FirebaseUserAPI();
    fetchUsers();
    _auth.authStateChanges().listen((user) {
      // Fetch user data whenever the auth state changes
      fetchUserInfo(user);
    });
  }

  // Getter for the user stream
  Stream<QuerySnapshot> get users => _userStream;

  // Fetch users from Firebase and notify listeners
  void fetchUsers() {
    _userStream = firebaseService.getAllUsers();
    notifyListeners();
  }

  // Add a new user to Firebase
  Future<void> addUser(AppUser user) async {
    String message = await firebaseService.addUser(user.toJson());
    print(message);
    fetchUsers(); // Refresh the user list after adding
  }

  // Edit an existing user in Firebase
  Future<void> editUser(String id, AppUser user) async {
    String message = await firebaseService.editUser(
      id,
      user.firstName,
      user.lastName,
      user.address,
      user.contactNumber,
      user.city,
      user.province,
      user.zipCode,
      user.userEmail,
    );
    print(message);
    fetchUsers(); // Refresh the user list after editing
  }

  // Delete a user from Firebase
  Future<void> deleteUser(String id) async {
    String message = await firebaseService.deleteUser(id);
    print(message);
    fetchUsers(); // Refresh the user list after deleting
  }

  // Refetch the users from Firebase
  void refetchUsers() {
    fetchUsers();
  }

  // Fetch user info using Firebase Authentication
  Future<void> fetchUserInfo(User? user) async {
    if (user != null) {
      // Get the email of the logged-in user
      String email = user.email!;
      print('Logged-in user email: $email');
      // You can perform additional actions here, such as fetching user data from Firestore
    }
  }
}