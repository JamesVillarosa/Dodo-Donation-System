import 'package:cmsc_23_project/api/user_auth_api.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserAuthProvider with ChangeNotifier {
  late AuthApi authApi;

  UserAuthProvider() {
    authApi = AuthApi();
  }

  Future<UserCredential?> signInWithGoogle() async {
    final credential = await authApi.signInWithGoogle();
    notifyListeners();
    return credential;
  }

  Future<void> linkGoogleWithEmailPassword(User? user, String email, String password) async {
    await authApi.linkGoogleWithEmailPassword(user, email, password);
    notifyListeners();
  }

  Future<void> signIn(String email, String password) async {
    await authApi.signIn(email, password);
    notifyListeners();
  }

  Future<UserCredential?> signUp(String email, String password) async {
    final credential = await authApi.signUp(email, password);
    notifyListeners();
    return credential;
  }

  Future<void> signOut() async {
    await authApi.signOut();
    notifyListeners();
  }
}
