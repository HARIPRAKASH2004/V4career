import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../models/user_model.dart';


class AuthService {
  // Singleton pattern
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;

  Future<UserModel?> login(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email, 
        password: password
      );
      
      // Auto-create/fix admin document if missing
      if (email == 'admin@v4career.com' && result.user != null) {
        await _ensureAdminDocument(result.user!);
      }

      return _fetchUserDetails(result.user);
    } on FirebaseAuthException catch (e) {
      // If admin user is missing, auto-create it
      if (e.code == 'user-not-found' && email == 'admin@v4career.com') {
        try {
          UserCredential result = await _auth.createUserWithEmailAndPassword(
            email: email,
            password: password,
          );
          
          if (result.user != null) {
            await result.user!.updateDisplayName('Admin');
            await _ensureAdminDocument(result.user!);
            return _fetchUserDetails(result.user!);
          }
        } catch (regError) {
           print("Admin auto-registration failed: $regError");
        }
      } 
      print("Login failed: ${e.message}");
      rethrow;
    } catch (e) {
      print("Login failed: $e");
      rethrow;
    }
  }

  Future<void> _ensureAdminDocument(User user) async {
    final docRef = _firestore.collection('users').doc(user.uid);
    final doc = await docRef.get();
    
    if (!doc.exists) {
      await docRef.set({
        'name': 'Admin',
        'email': user.email,
        'role': 'admin',
        'createdAt': FieldValue.serverTimestamp(),
      });
    } else {
      final data = doc.data() as Map<String, dynamic>;
      if (data['role'] != 'admin') {
        await docRef.update({'role': 'admin'});
      }
    }
  }
  
  Future<User?> signInWithGoogle() async {
    try {
      print("Starting Google Sign In...");
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        print("Google Sign In cancelled by user");
        return null;
      }

      print("Google user selected: ${googleUser.email}");
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      print("Signing into Firebase with Google credential...");
      final UserCredential userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;
      
      if (user != null) {
        print("Firebase sign in successful: ${user.uid}");
        
        // 1. Check if user document already exists by UID
        final userDoc = await _firestore.collection('users').doc(user.uid).get();
        
        if (!userDoc.exists) {
          print("Document not found for UID, checking by email...");
          // 2. Check if a document exists with this email (might be from email/password login)
          final emailQuery = await _firestore.collection('users')
              .where('email', isEqualTo: user.email)
              .limit(1)
              .get();

          if (emailQuery.docs.isNotEmpty) {
            print("Found existing document with same email. Linking to new UID.");
            final existingData = emailQuery.docs.first.data();
            // Create a new doc with existing data for the new UID
            await _firestore.collection('users').doc(user.uid).set({
              ...existingData,
              'updatedAt': FieldValue.serverTimestamp(),
            });
          } else {
            print("No existing document found. Auto-creating document from Google profile.");
            // Auto-create document so user skips 'Complete Profile' screen
            await _firestore.collection('users').doc(user.uid).set({
              'name': user.displayName ?? 'User',
              'email': user.email ?? '',
              'phone': '', // To be filled later if needed
              'role': user.email == 'admin@v4career.com' ? 'admin' : 'user',
              'createdAt': FieldValue.serverTimestamp(),
              'imageUrl': user.photoURL ?? '',
              'authMethod': 'google',
            });
          }
        } else {
           print("User document already exists for this UID.");
        }
      }

      return user;
    } catch (e) {
      print("Google Sign In failed with error: $e");
      rethrow;
    }
  }

  Future<UserModel?> _fetchUserDetails(User? user) async {
    if (user != null) {
      try {
        DocumentSnapshot userDoc = await _firestore.collection('users').doc(user.uid).get();
        if (userDoc.exists) {
          final data = userDoc.data() as Map<String, dynamic>;
          final roleStr = data['role'] ?? 'user';
          final role = roleStr == 'admin' ? UserRole.admin : UserRole.user;

          _currentUser = UserModel(
            id: user.uid,
            email: user.email ?? '',
            name: data['name'] ?? user.displayName ?? 'User',
            role: role,
          );
          return _currentUser;
        }
      } catch (e) {
        print("Error fetching user details: $e");
      }
    }
    return null;
  }
  
  Future<UserModel?> register({
    required String name, 
    required String email, 
    required String password, 
    required String phone
  }) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email, 
        password: password
      );
      User? user = result.user;

      if (user != null) {
        if (name.isNotEmpty) {
           await user.updateDisplayName(name);
        }
        
        // Save user to Firestore with default role
        await _firestore.collection('users').doc(user.uid).set({
          'name': name,
          'email': email,
          'phone': phone,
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
    } on FirebaseAuthException catch (e) {
      print("Registration failed (Auth): ${e.code} - ${e.message}");
      rethrow;
    } catch (e) {
      print("Registration failed: $e");
      rethrow;
    }
    return null;
  }

  Future<void> saveGoogleUser(User user, String phone) async {
     await _firestore.collection('users').doc(user.uid).set({
        'name': user.displayName ?? '',
        'email': user.email ?? '',
        'phone': phone,
        'role': 'user',
        'createdAt': FieldValue.serverTimestamp(),
        'imageUrl': user.photoURL,
      }, SetOptions(merge: true));

      _currentUser = UserModel(
          id: user.uid,
          email: user.email ?? '',
          name: user.displayName ?? '',
          role: UserRole.user,
      );
  }

  Future<void> logout() async {
    try {
      await _googleSignIn.signOut();
    } catch (_) {}
    await _auth.signOut();
    _currentUser = null;
  }
}

