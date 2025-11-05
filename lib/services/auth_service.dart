import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_user.dart';

class AuthService extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  User? get currentUser => _auth.currentUser;
  bool get isAuthenticated => currentUser != null;
  
  AppUser? _appUser;
  AppUser? get appUser => _appUser;
  
  AuthService() {
    _auth.authStateChanges().listen((User? user) {
      if (user != null) {
        _loadUserData(user.uid);
      } else {
        _appUser = null;
      }
      notifyListeners();
    });
  }
  
  Future<void> _loadUserData(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        _appUser = AppUser.fromFirestore(doc);
        notifyListeners();
      }
    } catch (e) {
      print('Error loading user data: $e');
    }
  }
  
  Future<String?> signInWithEmail(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'An error occurred';
    }
  }
  
  Future<String?> signUpWithEmail({
    required String email,
    required String password,
    required String name,
    required String phone,
    required bool isVendor,
  }) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      final user = userCredential.user!;
      
      // Create user document
      final appUser = AppUser(
        uid: user.uid,
        email: email,
        name: name,
        phone: phone,
        isVendor: isVendor,
        createdAt: DateTime.now(),
      );
      
      await _firestore.collection('users').doc(user.uid).set(appUser.toMap());
      
      // If vendor, create vendor profile
      if (isVendor) {
        await _firestore.collection('vendors').doc(user.uid).set({
          'name': name,
          'ownerUid': user.uid,
          'phone': phone,
          'email': email,
          'description': '',
          'imageUrl': '',
          'isActive': true,
          'rating': 0.0,
          'totalOrders': 0,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
      
      await _loadUserData(user.uid);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'An error occurred';
    }
  }
  
  Future<void> signOut() async {
    await _auth.signOut();
    _appUser = null;
    notifyListeners();
  }
  
  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }
}