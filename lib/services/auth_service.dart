import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;

  Future<UserModel?> login(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email, 
        password: password
      );
      User? user = result.user;

      if (user != null) {
        // Fetch role from Firestore
        DocumentSnapshot userDoc = await _firestore.collection('users').doc(user.uid).get();
        final roleStr = userDoc.exists ? (userDoc.data() as Map<String, dynamic>)['role'] ?? 'user' : 'user';
        final role = roleStr == 'admin' ? UserRole.admin : UserRole.user;

        _currentUser = UserModel(
          id: user.uid,
          email: user.email ?? email,
          name: user.displayName ?? 'User',
          role: role,
        );
        return _currentUser;
      }
    } catch (e) {
      print("Login failed: $e");
    }
    return null;
  }
  
  Future<UserModel?> register(String name, String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email, 
        password: password
      );
      User? user = result.user;

      if (user != null) {
        await user.updateDisplayName(name);
        
        // Save user to Firestore with default role
        await _firestore.collection('users').doc(user.uid).set({
          'name': name,
          'email': email,
          'role': 'user',
          'createdAt': FieldValue.serverTimestamp(),
        });

        _currentUser = UserModel(
          id: user.uid,
          email: email,
          name: name,
          role: UserRole.user,
        );
        return _currentUser;
      }
    } catch (e) {
      print("Registration failed: $e");
    }
    return null;
  }

  Future<void> logout() async {
    await _auth.signOut();
    _currentUser = null;
  }
}
