import 'package:cmsc_23_project/api/user_auth_api.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserAuthProvider with ChangeNotifier {
  late AuthApi authService;
  late Stream<User?> uStream;
  User? currentUser;

  late AuthApi authApi;

  UserAuthProvider() {
    authApi = AuthApi();
    authService = AuthApi();
    fetchAuthentication();
  }

  Stream<User?> get userStream => uStream;

  void fetchAuthentication() {
    uStream = authService.getUser();
    uStream.listen((user) {
      currentUser = user;
      notifyListeners();
    });

    // Listen for authentication state changes
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      currentUser = user;
      notifyListeners();
    });
  }

  Future<UserCredential?> signInWithGoogle() async {
    final credential = await authApi.signInWithGoogle();
    notifyListeners();
    return credential;
  }

  Future<void> linkGoogleWithEmailPassword(
      User? user, String email, String password) async {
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
