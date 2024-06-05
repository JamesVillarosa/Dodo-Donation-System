import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../api/user_api.dart';

class UserProvider with ChangeNotifier {
  late FirebaseUserAPI firebaseService;
  late Stream<QuerySnapshot> _userStream;

  UserProvider() {
    firebaseService = FirebaseUserAPI();
    fetchUsers();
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

  // Delete a user from Firebase
  Future<void> deleteUser(String id) async {
    String message = await firebaseService.deleteUser(id);
    print(message);
    fetchUsers(); // Refresh the user list after deleting
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> fetchUserInfo(String? email) async {
    DocumentSnapshot<Map<String, dynamic>> result = await firebaseService.fetchUserInfo(email!);
    return result;
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> fetchUserById(String id) {
    return firebaseService.fetchUserById(id);
  }
}