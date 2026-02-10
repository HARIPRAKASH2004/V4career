import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  String _id = '';
  String _name = 'Admin';
  String _email = '';
  String _phone = '';
  String _role = 'Admin';
  String _imageUrl = 'https://i.pravatar.cc/150?u=admin';
  bool _notificationsEnabled = true;
  String _appearance = 'System';

  // Dashboard Stats
  int _totalStudents = 0;
  int _activeRegistrations = 0;
  int _servicesEnrolled = 0;
  int _pendingVerifications = 0;

  String get id => _id;
  String get name => _name;
  String get email => _email;
  String get phone => _phone;
  String get role => _role;
  String get imageUrl => _imageUrl;
  bool get notificationsEnabled => _notificationsEnabled;
  String get appearance => _appearance;

  int get totalStudents => _totalStudents;
  int get activeRegistrations => _activeRegistrations;
  int get servicesEnrolled => _servicesEnrolled;
  int get pendingVerifications => _pendingVerifications;

  Future<void> fetchDashboardStats() async {
    try {
      // Perfect Sync: Count from 'users' collection with role 'user'
      final userSnapshot = await _firestore.collection('users')
          .where('role', isEqualTo: 'user')
          .get();
      _totalStudents = userSnapshot.size;

      // Pending verifications based on status flag in 'users'
      final pendingSnapshot = await _firestore.collection('users')
          .where('role', isEqualTo: 'user')
          .where('status', isEqualTo: 'pending')
          .get();
      _pendingVerifications = pendingSnapshot.size;

      final regSnapshot = await _firestore.collection('sessions').get();
      _activeRegistrations = regSnapshot.size;
      
      final serviceSnapshot = await _firestore.collection('services').get();
      _servicesEnrolled = serviceSnapshot.size;

      notifyListeners();
    } catch (e) {
      print("Error fetching dashboard stats: $e");
    }
  }

  Future<void> loadAdminData(String uid) async {
    try {
      _id = uid;
      await fetchDashboardStats();
      DocumentSnapshot doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        _name = data['name'] ?? _name;
        _email = data['email'] ?? _email;
        _phone = data['phone'] ?? _phone;
        _role = data['role'] ?? _role;
        _imageUrl = data['imageUrl'] ?? _imageUrl;
        _notificationsEnabled = data['notificationsEnabled'] ?? _notificationsEnabled;
        _appearance = data['appearance'] ?? _appearance;
        notifyListeners();
      }
    } catch (e) {
      print("Error loading admin data: $e");
    }
  }

  Future<void> updateProfile({
    String? name,
    String? email,
    String? phone,
    String? imageUrl,
    String? role,
  }) async {
    if (_id.isEmpty) return;
    
    Map<String, dynamic> updates = {};
    if (name != null) { _name = name; updates['name'] = name; }
    if (email != null) { _email = email; updates['email'] = email; }
    if (phone != null) { _phone = phone; updates['phone'] = phone; }
    if (imageUrl != null) { _imageUrl = imageUrl; updates['imageUrl'] = imageUrl; }
    if (role != null) { _role = role; updates['role'] = role; }
    
    notifyListeners();
    
    try {
      await _firestore.collection('users').doc(_id).update(updates);
    } catch (e) {
      print("Error updating admin profile: $e");
    }
  }

  Future<void> updatePreferences({
    bool? notificationsEnabled,
    String? appearance,
  }) async {
    if (_id.isEmpty) return;

    Map<String, dynamic> updates = {};
    if (notificationsEnabled != null) {
      _notificationsEnabled = notificationsEnabled;
      updates['notificationsEnabled'] = notificationsEnabled;
    }
    if (appearance != null) {
      _appearance = appearance;
      updates['appearance'] = appearance;
    }

    notifyListeners();

    try {
      await _firestore.collection('users').doc(_id).update(updates);
    } catch (e) {
      print("Error updating preferences: $e");
    }
  }
}
