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

  Future<OAuthCredential?> createGoogleUser() async {
    final oAuthCredential = await authApi.createGoogleUser();
    notifyListeners();
    return oAuthCredential;
  }

  Future<UserCredential?> signInWithGoogle(OAuthCredential? oAuthCredential) async {
    final credential = await authApi.signInWithGoogle(oAuthCredential);
    notifyListeners();
    return credential;
  }

  Future<void> signOut() async {
    await authApi.signOut();
    notifyListeners();
  }
}
