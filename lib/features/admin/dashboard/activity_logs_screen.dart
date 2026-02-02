import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ActivityLogsScreen extends StatelessWidget {
  const ActivityLogsScreen({super.key});

  final List<Map<String, dynamic>> _activities = const [
    {
      'icon': Icons.person_add_outlined,
      'color': Color(0xFFFF6F3D),
      'title': '12 new students registered',
      'subtitle': '5 min ago · via mobile app',
      'category': 'Registrations',
    },
    {
      'icon': Icons.calendar_today_outlined,
      'color': Color(0xFF2563EB),
      'title': 'Service sessions scheduled',
      'subtitle': '12 min ago · 8 upcoming sessions',
      'category': 'Sessions',
    },
    {
      'icon': Icons.analytics_outlined,
      'color': Color(0xFF10B981),
      'title': 'Weekly performance report generated',
      'subtitle': '1 hour ago · PDF exported',
      'category': 'Reports',
    },
    {
      'icon': Icons.update_rounded,
      'color': Color(0xFF8B5CF6),
      'title': 'Service "Resume Builder" updated',
      'subtitle': '2 hours ago · by Admin',
      'category': 'Updates',
    },
    {
      'icon': Icons.feedback_outlined,
      'color': Colors.amber,
      'title': 'New feedback received from Hari',
      'subtitle': '3 hours ago · 5 star rating',
      'category': 'Feedback',
    },
    {
      'icon': Icons.verified_user_outlined,
      'color': Colors.teal,
      'title': 'Student "Arjun Singh" verified',
      'subtitle': '5 hours ago · Manual verification',
      'category': 'Verification',
    },
    {
      'icon': Icons.person_add_outlined,
      'color': Color(0xFFFF6F3D),
      'title': '5 new students registered',
      'subtitle': 'Yesterday · via website',
      'category': 'Registrations',
    },
    {
      'icon': Icons.calendar_today_outlined,
      'color': Color(0xFF2563EB),
      'title': '4 Mock Interviews completed',
      'subtitle': 'Yesterday · All feedback sent',
      'category': 'Sessions',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Activity Logs',
          style: GoogleFonts.poppins(
            color: const Color(0xFF1E293B),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_rounded, color: Color(0xFF1E293B)),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _activities.length,
        itemBuilder: (context, index) {
          final activity = _activities[index];
          return _buildActivityItem(activity);
        },
      ),
    );
  }

  Widget _buildActivityItem(Map<String, dynamic> activity) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: (activity['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(activity['icon'], color: activity['color'], size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity['title'],
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  activity['subtitle'],
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              activity['category'],
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF2563EB),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
