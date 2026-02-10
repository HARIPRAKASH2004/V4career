import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:v4career/state/user_provider.dart';
import 'package:v4career/state/service_provider.dart';
import 'package:v4career/state/announcement_provider.dart';
import 'package:v4career/state/session_provider.dart';

import '../registration/student_registration_screen.dart';
import '../home/service_screen.dart';
import '../resume/screens/resume_builder_screen.dart';
import '../resume/screens/mock_interview_screen.dart';
import '../courses/upskilling_screen.dart';
import '../courses/placement_assistance_screen.dart';
import '../notifications/notifications_screen.dart';
import '../analytics/analytics_screen.dart';
import 'my_services_screen.dart';
import '../profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      _HomeTab(onPerformanceTap: () => setState(() => _currentIndex = 2)),
      const MyServicesScreen(),
      const AnalyticsScreen(),
      const NotificationsScreen(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFFF6F3D),
        unselectedItemColor: Colors.grey.shade400,
        selectedLabelStyle: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.bold),
        unselectedLabelStyle: GoogleFonts.inter(fontSize: 11),
        elevation: 10,
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment_rounded), label: 'My Services'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics_rounded), label: 'Performance'),
          BottomNavigationBarItem(icon: Icon(Icons.announcement_rounded), label: 'Announcements'),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  final VoidCallback onPerformanceTap;
  const _HomeTab({super.key, required this.onPerformanceTap});

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final sessionProvider = context.watch<SessionProvider>();
    final currentUser = FirebaseAuth.instance.currentUser;
    
    // Perfect Sync: Filter sessions to only show those belonging to this user
    final upcomingSessions = sessionProvider.sessions.where((s) => s.studentId == currentUser?.uid).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          'v4career',
          style: GoogleFonts.poppins(
            color: const Color(0xFFFF6F3D),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
              child: CircleAvatar(
                backgroundColor: const Color(0xFFEDEDED),
                backgroundImage: userProvider.imageUrl.isNotEmpty ? NetworkImage(userProvider.imageUrl) : null,
                child: userProvider.imageUrl.isEmpty 
                    ? Text(userProvider.name.isNotEmpty ? userProvider.name[0] : 'U', 
                        style: TextStyle(color: Colors.orange.shade700, fontWeight: FontWeight.bold))
                    : null,
              ),
            ),
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // Add refresh logic if needed
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                  boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.poppins(color: const Color(0xFF1E293B), fontSize: 20),
                        children: [
                          const TextSpan(text: 'Hello, '),
                          TextSpan(
                            text: '${userProvider.name} 👋',
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text('Let\'s reach your career goals today.', style: GoogleFonts.inter(color: Colors.grey[500], fontSize: 13)),
                    const SizedBox(height: 20),
                    
                    /// HERO CARD
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2563EB), Color(0xFF4F46E5)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: const Color(0xFF4F46E5).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
                                child: const Text('PRO MEMBER', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                              ),
                              const Icon(Icons.stars, color: Colors.white70, size: 20),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const Text('Complete your\nResume profile', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, height: 1.2)),
                          const SizedBox(height: 8),
                          const Text('You are just 2 steps away from\napplying to top companies.', style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.4)),
                          const SizedBox(height: 20),
                          GestureDetector(
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ResumeBuilderScreen())),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                              child: const Text('Continue Building', style: TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.bold, fontSize: 13)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              
              /// UPCOMING SESSIONS
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Upcoming Sessions', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.bold, color: const Color(0xFF1E293B))),
                        Text('View all', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF2563EB))),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (upcomingSessions.isEmpty)
                      _buildEmptySessions()
                    else
                      ...upcomingSessions.take(2).map((session) => _buildSessionCard(session)),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// TRENDING SKILLS
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Trending Skills', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.bold, color: const Color(0xFF1E293B))),
                    TextButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UpskillingScreen())),
                      child: const Text('View all', style: TextStyle(color: Color(0xFFFF6F3D), fontSize: 12)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 165,
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _TrendingCard(
                      title: 'GenAI\nMastery',
                      subtitle: '450+ Enrolled',
                      color: const Color(0xFF8B5CF6),
                      icon: Icons.psychology,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UpskillingScreen())),
                    ),
                    _TrendingCard(
                      title: 'Full Stack\nDevelopment',
                      subtitle: 'Top Rated',
                      color: const Color(0xFF10B981),
                      icon: Icons.code,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UpskillingScreen())),
                    ),
                    _TrendingCard(
                      title: 'Product\nDesign',
                      subtitle: 'New',
                      color: const Color(0xFFF59E0B),
                      icon: Icons.design_services,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UpskillingScreen())),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// SERVICES GRID
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Our Services', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.bold, color: const Color(0xFF1E293B))),
                    const SizedBox(height: 16),
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.1,
                      children: [
                        _ServiceCard(title: 'Resume Builder', icon: Icons.description_outlined, color: Colors.blue.shade50, iconColor: Colors.blue, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ResumeBuilderScreen()))),
                        _ServiceCard(title: 'Mock Interview', icon: Icons.videocam_outlined, color: Colors.purple.shade50, iconColor: Colors.purple, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MockInterviewScreen()))),
                        _ServiceCard(title: 'Upskilling', icon: Icons.rocket_launch_outlined, color: Colors.orange.shade50, iconColor: Colors.orange, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UpskillingScreen()))),
                        _ServiceCard(title: 'Placement', icon: Icons.business_center_outlined, color: Colors.teal.shade50, iconColor: Colors.teal, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlacementAssistanceScreen()))),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              /// PERFORMANCE SECTION
              GestureDetector(
                onTap: onPerformanceTap,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  child: Row(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          const SizedBox(width: 50, height: 50, child: CircularProgressIndicator(value: 0.68, color: Colors.white, backgroundColor: Colors.white24, strokeWidth: 4)),
                          Text('68%', style: GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Keep it up, ${userProvider.name}!', style: GoogleFonts.inter(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text('You are on track to land your dream job.', style: GoogleFonts.inter(color: Colors.white.withOpacity(0.7), fontSize: 11)),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: Colors.white70),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSessionCard(Session session) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF2563EB).withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFFF6F3D).withOpacity(0.1), borderRadius: BorderRadius.circular(14)),
            child: const Icon(Icons.video_call_rounded, color: Color(0xFFFF6F3D), size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${session.role} - ${session.round}", 
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))
                ),
                const SizedBox(height: 4),
                Text(
                  '${session.date.day}/${session.date.month}/${session.date.year} • ${session.time}', 
                  style: TextStyle(fontSize: 12, color: Colors.grey[600])
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(color: const Color(0xFF2563EB), borderRadius: BorderRadius.circular(10)),
            child: const Text('Join Now', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptySessions() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(20)),
      child: Center(
        child: Text('No upcoming sessions scheduled.', style: GoogleFonts.inter(color: Colors.grey, fontSize: 13)),
      ),
    );
  }
}

class _TrendingCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const _TrendingCard({required this.title, required this.subtitle, required this.color, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 130,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.2))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))]),
              child: Icon(icon, color: color, size: 20),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1E293B), height: 1.3)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: color.withOpacity(0.8))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final Color iconColor;
  final VoidCallback onTap;

  const _ServiceCard({required this.title, required this.icon, required this.color, required this.iconColor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.grey.shade100, blurRadius: 10, offset: const Offset(0, 4))]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: color, shape: BoxShape.circle), child: Icon(icon, color: iconColor, size: 28)),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF334155))),
          ],
        ),
      ),
    );
  }
}
