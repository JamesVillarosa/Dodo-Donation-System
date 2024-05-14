import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthApi {
  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;
      final oAuthCredential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );

      await FirebaseAuth.instance.signInWithCredential(oAuthCredential);
    } on FirebaseAuthException catch (e) {
      print(e.code);
    }
  }

  Future<void> linkGoogleWithEmailPassword(User? user, email, String password) async {
    final emailPasswordCredential = EmailAuthProvider.credential(email: email, password: password);
    try {
      await user?.linkWithCredential(emailPasswordCredential);
    } on FirebaseAuthException catch (e) {
      print(e.code);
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