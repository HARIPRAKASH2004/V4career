import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';

class UserProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String _name = 'User';
  String _email = '';
  String _role = 'user';
  String _imageUrl = '';
  List<String> _enrolledServices = [];
  bool _isLoading = false;
  StreamSubscription? _userSubscription;

  String get name => _name;
  String get email => _email;
  String get role => _role;
  String get imageUrl => _imageUrl;
  List<String> get enrolledServices => _enrolledServices;
  bool get isLoading => _isLoading;

  UserProvider() {
    _init();
  }

  void _init() {
    _auth.authStateChanges().listen((user) {
      _userSubscription?.cancel();
      if (user != null) {
        _listenToUserData(user.uid);
      } else {
        _reset();
      }
    });
  }

  void _listenToUserData(String uid) {
    _isLoading = true;
    notifyListeners();

    _userSubscription = _firestore.collection('users').doc(uid).snapshots().listen((doc) {
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        _name = data['name'] ?? 'User';
        _email = data['email'] ?? '';
        _role = data['role'] ?? 'user';
        _imageUrl = data['imageUrl'] ?? '';
        _enrolledServices = List<String>.from(data['enrolledServices'] ?? []);
      }
      _isLoading = false;
      notifyListeners();
    }, onError: (e) {
      print("Error listening to user data: $e");
      _isLoading = false;
      notifyListeners();
    });
  }

  void _reset() {
    _name = 'User';
    _email = '';
    _imageUrl = '';
    _enrolledServices = [];
    _isLoading = false;
    _userSubscription?.cancel();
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
