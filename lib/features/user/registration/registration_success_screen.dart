import 'dart:async';
import 'package:flutter/material.dart';
import 'package:v4career/features/user/home/home_screen.dart';


class _ProgressItem {
  final String title;
  final String subtitle;
  final IconData icon;

  _ProgressItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

class _ProgressTile extends StatelessWidget {
  final _ProgressItem item;
  final bool active;

  const _ProgressTile({
    required this.item,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor:
            active ? Colors.green : Colors.grey.shade300,
        child: Icon(
          item.icon,
          color: active ? Colors.white : Colors.grey,
        ),
      ),
      title: Text(
        item.title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: active ? Colors.black : Colors.grey,
        ),
      ),
      subtitle: Text(
        item.subtitle,
        style: TextStyle(
          color: active ? Colors.black54 : Colors.grey,
        ),
      ),
    );
  }
}

class RegistrationSuccessScreen extends StatefulWidget {
  const RegistrationSuccessScreen({super.key});

  @override
  State<RegistrationSuccessScreen> createState() =>
      _RegistrationSuccessScreenState();
}

class _RegistrationSuccessScreenState
    extends State<RegistrationSuccessScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  int _currentStep = 0;

  final List<_ProgressItem> _steps = [
    _ProgressItem(
      title: "Profile created",
      subtitle: "Your basic details have been saved securely.",
      icon: Icons.check_circle,
    ),
    _ProgressItem(
      title: "Verify & complete",
      subtitle: "Add education, skills, and career interests next.",
      icon: Icons.verified_user,
    ),
    _ProgressItem(
      title: "Start your journey",
      subtitle: "Access resume builder, mock interviews, and programs.",
      icon: Icons.rocket_launch,
    ),
  ];

  @override
  void initState() {
    super.initState();

    /// Success ring animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _scaleAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.elasticOut);

    _controller.forward();

    /// Auto progress tracker
    _autoProgress();

    /// Notify admin
    _notifyAdmin();
  }

  void _autoProgress() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentStep < _steps.length) {
        setState(() => _currentStep++);
      } else {
        timer.cancel();
      }
    });
  }

  /// 🔔 Admin Notification (API / Firebase placeholder)
  void _notifyAdmin() {
    // Example:
    // FirebaseFirestore.instance.collection('registrations').add({...});
    debugPrint("Admin notified: New student registered");
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// 🚫 Disable back navigation
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 30),

                /// Animated Success Ring
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Container(
                    height: 120,
                    width: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.green.withOpacity(0.15),
                    ),
                    child: const Center(
                      child: CircleAvatar(
                        radius: 35,
                        backgroundColor: Colors.green,
                        child: Icon(
                          Icons.check,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  "Registration successful",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Welcome to v4career! Your account is now created.\nNext, complete your student profile.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade600),
                ),

                const SizedBox(height: 30),

                /// Progress Tracker
                Expanded(
                  child: ListView.builder(
                    itemCount: _steps.length,
                    itemBuilder: (context, index) {
                      final isActive = index < _currentStep;
                      return _ProgressTile(
                        item: _steps[index],
                        active: isActive,
                      );
                    },
                  ),
                ),

                /// CTA Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => const HomeScreen(),
    ),
  );
},

                    child: const Text(
                      "Back to Dashboard",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
