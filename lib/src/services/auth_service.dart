import 'dart:developer' as developer;
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> get user => _auth.authStateChanges();

  Future<UserCredential?> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
          email: email, password: password);
    } catch (e, s) {
      developer.log(
        'Error signing in',
        name: 'com.example.myapp.auth',
        error: e,
        stackTrace: s,
      );
      return null;
    }
  }

  Future<UserCredential?> createUserWithEmailAndPassword(
      String email, String password, String displayName) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      await userCredential.user?.updateDisplayName(displayName);
      return userCredential;
    } catch (e, s) {
      developer.log(
        'Error creating user',
        name: 'com.example.myapp.auth',
        error: e,
        stackTrace: s,
      );
      return null;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
