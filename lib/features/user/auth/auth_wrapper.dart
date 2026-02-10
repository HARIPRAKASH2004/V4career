import 'package:flutter/material.dart';
import 'complete_profile_screen.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:v4career/features/user/onboarding/landing_screen.dart';
import 'package:v4career/features/user/home/home_screen.dart';
import 'package:v4career/features/admin/dashboard/dashboard_screen.dart';
import 'package:v4career/state/admin_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;
        if (snapshot.hasData && user != null) {
          print("AuthWrapper: User is logged in (${user.uid})");
          
          // User is logged in, now check role in Firestore
          return StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance.collection('users').doc(user.uid).snapshots(),
            builder: (context, docSnapshot) {
              if (docSnapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }

              if (docSnapshot.hasError) {
                print("AuthWrapper: Firestore Error: ${docSnapshot.error}");
                return Scaffold(
                  body: Center(
                    child: Text("Error loading profile. Please try again later.\n${docSnapshot.error}"),
                  ),
                );
              }

              if (docSnapshot.hasData && docSnapshot.data != null && docSnapshot.data!.exists) {
                final data = docSnapshot.data!.data() as Map<String, dynamic>;
                String role = data['role'] ?? 'user';
                
                // Extra safety: force admin role if email matches admin@v4career.com
                if (user.email == 'admin@v4career.com') {
                  role = 'admin';
                }

                print("AuthWrapper: User document exists. Role: $role");
                
                if (role == 'admin') {
                  // Pre-load admin data
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    context.read<AdminProvider>().loadAdminData(user.uid);
                  });
                  return const AdminDashboardScreen();
                } else {
                  return const HomeScreen();
                }
              }

              // Safety check even if document doesn't exist yet for admin
              if (user.email == 'admin@v4career.com') {
                print("AuthWrapper: Admin detected by email, redirected to Dashboard.");
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  context.read<AdminProvider>().loadAdminData(user.uid);
                });
                return const AdminDashboardScreen();
              }

              // Fallback if user doc doesn't exist
              print("AuthWrapper: User document does not exist. Redirecting to CompleteProfileScreen.");
              return CompleteProfileScreen(googleUser: user);
            },
          );
        }

        // User is not logged in
        print("AuthWrapper: User is not logged in. Showing LandingScreen.");
        return const LandingScreen();
      },
    );
  }
}
