import 'package:flutter/material.dart';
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

        if (snapshot.hasData && snapshot.data != null) {
          // User is logged in, now check role in Firestore
          return FutureBuilder<DocumentSnapshot>(
            future: FirebaseFirestore.instance.collection('users').doc(snapshot.data!.uid).get(),
            builder: (context, docSnapshot) {
              if (docSnapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }

              if (docSnapshot.hasData && docSnapshot.data!.exists) {
                final role = (docSnapshot.data!.data() as Map<String, dynamic>)['role'] ?? 'user';
                
                if (role == 'admin') {
                  // Pre-load admin data
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    context.read<AdminProvider>().loadAdminData(snapshot.data!.uid);
                  });
                  return const AdminDashboardScreen();
                } else {
                  return const HomeScreen();
                }
              }

              // Fallback if user doc doesn't exist
              return const LandingScreen();
            },
          );
        }

        // User is not logged in
        return const LandingScreen();
      },
    );
  }
}
