import 'package:cmsc_23_project/api/auth_api.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  late AuthApi authApi;
  late Stream<User?> userStream;

  AuthProvider() {
    authApi = AuthApi();
    fetchAuth();
  }

  void fetchAuth() {
    userStream = authApi.getUser();
    notifyListeners();
  }

  Future<void> signInWithGoogle() async {
    final credential = await authApi.signInWithGoogle();
    notifyListeners();
  }

  Future<void> linkGoogleWithEmailPassword(User? user, String email, String password) async {
    final credential = await authApi.linkGoogleWithEmailPassword(user, email, password);
    notifyListeners();
  }

  Future<void> signOut() async {
    await authApi.signOut();
    notifyListeners();
  }
}
