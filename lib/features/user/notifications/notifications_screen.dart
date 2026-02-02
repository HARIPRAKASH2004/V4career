import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:v4career/state/announcement_provider.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final announcements = context.watch<AnnouncementProvider>().announcements;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Announcements',
          style: TextStyle(
            color: Color(0xFF1E293B),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Global Announcements from Admin
          ...announcements.map((a) => _notificationItem(
            title: a.title,
            message: a.content,
            time: a.timeText,
            isRead: false,
            isAnnouncement: true,
            isPinned: a.isPinned,
          )),

          if (announcements.isNotEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Earlier Notifications', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
            ),

          _notificationItem(
            title: 'Welcome to V4Career!',
            message: 'Start your journey by creating a resume.',
            time: '2 hours ago',
            isRead: false,
          ),
          _notificationItem(
            title: 'Profile Update',
            message: 'Your profile is 68% complete. Add more details!',
            time: '1 day ago',
            isRead: true,
          ),
        ],
      ),
    );
  }

  Widget _notificationItem({
    required String title,
    required String message,
    required String time,
    required bool isRead,
    bool isAnnouncement = false,
    bool isPinned = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isPinned ? const Color(0xFFFFF7ED) : (isRead ? Colors.white : Colors.blue.shade50),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isPinned ? const Color(0xFFFFEDD5) : (isRead ? Colors.grey.shade200 : Colors.blue.shade100),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isAnnouncement 
                ? const Color(0xFF1E3A4B).withOpacity(0.1) 
                : (isRead ? Colors.grey.shade100 : Colors.blue.shade100),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isAnnouncement ? Icons.campaign : Icons.notifications,
              size: 20,
              color: isAnnouncement 
                ? const Color(0xFF1E3A4B) 
                : (isRead ? Colors.grey : Colors.blue),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: isRead ? Colors.grey.shade700 : Colors.black,
                        ),
                      ),
                    ),
                    if (isPinned)
                      const Icon(Icons.push_pin_rounded, size: 14, color: Color(0xFFF59E0B)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
