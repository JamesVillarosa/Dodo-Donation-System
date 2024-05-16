import 'package:cmsc_23_project/api/user_auth_api.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserAuthProvider with ChangeNotifier {
  late AuthApi authApi;
  late Stream<User?> userStream;

  UserAuthProvider() {
    authApi = AuthApi();
    fetchAuth();
  }

  Stream<User?> get uStream => userStream;

  void fetchAuth() {
    userStream = authApi.getUser();
    notifyListeners();
  }

  Future<void> signInWithGoogle() async {
    await authApi.signInWithGoogle();
    notifyListeners();
  }

  Future<void> linkGoogleWithEmailPassword(User? user, String email, String password) async {
    await authApi.linkGoogleWithEmailPassword(user, email, password);
    notifyListeners();
  }

  Future<void> signIn(String email, String password) async {
    await authApi.signIn(email, password);
    notifyListeners();
  }

  Future<void> signUp(String email, String password) async {
    await authApi.signUp(email, password);
    notifyListeners();
  }

  Future<void> signOut() async {
    await authApi.signOut();
    notifyListeners();
  }
}
