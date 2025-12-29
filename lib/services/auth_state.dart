import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

/// 🔹 Authentication + Firestore handling
class AuthState with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  User? _currentUser;
  User? get currentUser => _currentUser;

  AuthState() {
    _initAuthState();
  }

  /// 🔹 Initialize auth state on app startup
  void _initAuthState() {
    _auth.authStateChanges().listen((User? user) {
      _currentUser = user;
      _isAuthenticated = user != null;
      _isLoading = false; // ✅ Done loading after first event
      notifyListeners();
    });
  }

  /// 🔹 SIGN UP
  Future<String?> signUpWithEmailPassword(
    String email,
    String password,
    String displayName,
  ) async {
    try {
      _setLoading(true);

      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      User? user = userCredential.user;

      if (user != null) {
        // Save user profile in Firestore
        await _firestore.collection("users").doc(user.uid).set({
          "uid": user.uid,
          "email": email,
          "displayName": displayName,
          "createdAt": FieldValue.serverTimestamp(),
        });

        await user.updateDisplayName(displayName);
        await user.reload();

        _currentUser = _auth.currentUser;
        _isAuthenticated = true;
        notifyListeners();
      }

      return null; // ✅ Success
    } on FirebaseAuthException catch (e) {
      debugPrint("❌ Sign up failed: ${e.message}");
      return e.message ?? "Authentication failed.";
    } catch (e) {
      debugPrint("❌ Sign up error: $e");
      return "An unexpected error occurred.";
    } finally {
      _setLoading(false);
    }
  }

  /// 🔹 SIGN IN
  Future<String?> signInWithEmailPassword(String email, String password) async {
    try {
      _setLoading(true);

      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      _currentUser = userCredential.user;
      _isAuthenticated = _currentUser != null;
      notifyListeners();

      return null; // ✅ Success
    } on FirebaseAuthException catch (e) {
      debugPrint("❌ Login failed: ${e.message}");
      return e.message ?? "Authentication failed.";
    } catch (e) {
      debugPrint("❌ Login error: $e");
      return "An unexpected error occurred.";
    } finally {
      _setLoading(false);
    }
  }

  /// 🔹 RESET PASSWORD
  Future<String?> resetPassword(String email) async {
    try {
      _setLoading(true);
      await _auth.sendPasswordResetEmail(email: email);
      return null; // ✅ Success
    } on FirebaseAuthException catch (e) {
      debugPrint("❌ Reset password failed: ${e.message}");
      return e.message ?? "Reset failed.";
    } catch (e) {
      debugPrint("❌ Reset password error: $e");
      return "An unexpected error occurred.";
    } finally {
      _setLoading(false);
    }
  }

  /// 🔹 LOGOUT
  Future<void> signOut() async {
    try {
      _setLoading(true);
      await _auth.signOut();
      _currentUser = null;
      _isAuthenticated = false;
      notifyListeners();
    } catch (e) {
      debugPrint("❌ Sign out error: $e");
    } finally {
      _setLoading(false);
    }
  }

  /// 🔹 Utility: update loading state
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
