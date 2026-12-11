import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';

class AuthService {

  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<void> login(String email, String password) async {
    await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signup(String email, String password) async {
    await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> googleLogin() async {

    if (kIsWeb) {
      await auth.signInWithPopup(GoogleAuthProvider());
    } else {
      await GoogleSignIn.instance.initialize();

      final googleUser =
          await GoogleSignIn.instance.authenticate();

      final googleAuth = googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      await auth.signInWithCredential(credential);
    }
  }

  Future<void> logout() async {

    if (!kIsWeb) {
      await GoogleSignIn.instance.signOut();
    }

    await auth.signOut();
  }
}
