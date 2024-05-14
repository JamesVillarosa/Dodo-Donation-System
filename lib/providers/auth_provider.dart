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

  Future<UserCredential?> signInWithGoogle() async {
    final credential = await authApi.signInWithGoogle();
    notifyListeners();
    return credential;
  }

  Future<UserCredential?> linkGoogleWithEmailPassword(User? user, String email, String password) async {
    final credential = await authApi.linkGoogleWithEmailPassword(user, email, password);
    notifyListeners();
    return credential;
  }

  Future<void> signOut() async {
    await authApi.signOut();
    notifyListeners();
  }
}
