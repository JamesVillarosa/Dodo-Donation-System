import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthApi {
  Future<OAuthCredential?> createGoogleUser() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;
      final oAuthCredential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );
      return oAuthCredential;
    } on FirebaseException catch (e) {
      print(e.code);
      return null;
    }
  }

  Future<UserCredential?> signInWithGoogle(OAuthCredential? oAuthCredential) async {
    if (oAuthCredential == null) {
      return null;
    }

    try {
      return await FirebaseAuth.instance.signInWithCredential(oAuthCredential);
    } on FirebaseException catch (e) {
      print(e.code);
      return null;
    }
  }

  Stream<User?> getUser() {
    return FirebaseAuth.instance.authStateChanges();
  }

  Future<void> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn().signOut();
    } on FirebaseException catch (e) {
      print(e.code);
    }
  }
}