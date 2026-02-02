import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String _name = 'User';
  String _email = '';
  String _imageUrl = '';
  List<String> _enrolledServices = [];
  bool _isLoading = false;

  String get name => _name;
  String get email => _email;
  String get imageUrl => _imageUrl;
  List<String> get enrolledServices => _enrolledServices;
  bool get isLoading => _isLoading;

  UserProvider() {
    _init();
  }

  void _init() {
    _auth.authStateChanges().listen((user) {
      if (user != null) {
        _loadUserData(user.uid);
      } else {
        _reset();
      }
    });
  }

  Future<void> _loadUserData(String uid) async {
    _isLoading = true;
    notifyListeners();

    try {
      DocumentSnapshot doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        _name = data['name'] ?? 'User';
        _email = data['email'] ?? '';
        _imageUrl = data['imageUrl'] ?? '';
        _enrolledServices = List<String>.from(data['enrolledServices'] ?? []);
      }
    } catch (e) {
      print("Error loading user data: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _reset() {
    _name = 'User';
    _email = '';
    _imageUrl = '';
    _enrolledServices = [];
    notifyListeners();
  }

  Future<void> updateProfile({String? name, String? imageUrl}) async {
    final user = _auth.currentUser;
    if (user == null) return;

    Map<String, dynamic> updates = {};
    if (name != null) {
      _name = name;
      updates['name'] = name;
    }
    if (imageUrl != null) {
      _imageUrl = imageUrl;
      updates['imageUrl'] = imageUrl;
    }

    notifyListeners();

    try {
      await _firestore.collection('users').doc(user.uid).update(updates);
    } catch (e) {
      print("Error updating profile: $e");
    }
  }
}
