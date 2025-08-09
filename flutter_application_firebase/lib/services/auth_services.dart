import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthServices extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance; // Fixed: FirebaseAuth.instance instead of Firebase.instance

  User? get user => _auth.currentUser;

  Future<void> login(String email, String password) async {
    await _auth.signInWithEmailAndPassword( // Fixed: signInWithEmailAndPassword instead of signInWwithEmailAndPassword
      email: email,
      password: password,
    );
    notifyListeners();
  }

  Future<void> register(String email, String password) async { // Fixed: proper parameter syntax
    await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    notifyListeners();
  }

  Future<void> logout() async {
    await _auth.signOut();
    notifyListeners();
  }
}