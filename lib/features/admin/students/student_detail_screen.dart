import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:v4career/state/student_provider.dart';
import 'package:v4career/state/announcement_provider.dart';

class StudentDetailScreen extends StatelessWidget {
  final String studentId;

  const StudentDetailScreen({super.key, required this.studentId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StudentProvider>();
    final student = provider.students.firstWhere(
      (s) => s.id == studentId,
      orElse: () => provider.students.first,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Student Profile',
          style: TextStyle(
            color: Color(0xFF1E293B),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onSelected: (value) => _handleMenuAction(context, student, value),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit_outlined, size: 18),
                    SizedBox(width: 8),
                    Text('Edit Profile'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'deactivate',
                child: Row(
                  children: [
                    Icon(Icons.block_flipped, size: 18),
                    SizedBox(width: 8),
                    Text('Mark Inactive'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete_outline_rounded, size: 18, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Delete Student', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Header Section
                Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: NetworkImage(student.image),
                        backgroundColor: Colors.grey.shade200,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        student.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        student.email,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade500,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildStatusBadge(student.status),
                      const SizedBox(height: 24),
                      // Communication Icons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildCommunicationIcon(Icons.call_outlined),
                          const SizedBox(width: 20),
                          _buildCommunicationIcon(Icons.mail_outline_rounded),
                          const SizedBox(width: 20),
                          _buildCommunicationIcon(Icons.chat_bubble_outline_rounded),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Personal Information
                _buildSectionHeader(Icons.person_outline_rounded, 'Personal Information'),
                _buildInfoTile('Phone Number', student.phone),
                _buildInfoTile('Date of Birth', student.dob),
                _buildInfoTile('Gender', student.gender),
                _buildInfoTile('Location', student.location),

                const Divider(height: 40, thickness: 8, color: Color(0xFFF8FAFC)),

                // Education
                _buildSectionHeader(Icons.school_outlined, 'Education'),
                _buildInfoTile('Qualification', student.qualification),
                _buildInfoTile('College / University', student.university),
                _buildInfoTile('Passing Year', student.passingYear),

                const Divider(height: 40, thickness: 8, color: Color(0xFFF8FAFC)),

                // Career Interests
                _buildSectionHeader(Icons.interests_outlined, 'Career Interests'),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: student.interests.map((interest) => _buildInterestChip(interest)).toList(),
                  ),
                ),

                const Divider(height: 40, thickness: 8, color: Color(0xFFF8FAFC)),

                // Engagement Stats
                _buildSectionHeader(Icons.analytics_outlined, 'Engagement Stats'),
                _buildStatItem('Profile Completed', '${student.completionPercentage}%', isPercentage: true),
                _buildStatItem('Mock Interviews', '2'),
                _buildStatItem('Services Enrolled', '1'),

                const SizedBox(height: 40),
              ],
            ),
          ),
          
          // Action Buttons
          if (student.status == 'Pending')
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _updateStatus(context, student, 'Rejected'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Reject Profile', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _updateStatus(context, student, 'Active'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                        child: const Text('Accept Profile', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _handleMenuAction(BuildContext context, Student student, String action) {
    switch (action) {
      case 'edit':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Edit feature coming soon!')),
        );
        break;
      case 'deactivate':
        _updateStatus(context, student, 'Inactive');
        break;
      case 'delete':
        _showDeleteConfirmation(context, student);
        break;
    }
  }

  void _showDeleteConfirmation(BuildContext context, Student student) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Student', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to delete ${student.name}? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              context.read<StudentProvider>().removeStudent(student.id);
              Navigator.pop(dialogContext); // Close dialog
              Navigator.pop(context); // Go back to list
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Student profile deleted')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _updateStatus(BuildContext context, Student student, String status) {
    context.read<StudentProvider>().updateStudentStatus(student.id, status);
    
    // Send Notification to User
    context.read<AnnouncementProvider>().addAnnouncement(
      Announcement(
  id: DateTime.now().millisecondsSinceEpoch.toString(),
  title: status == 'Active' ? 'Profile Verified!' : 'Profile Update',
  content: status == 'Active'
      ? 'Congratulations ${student.name}! Your profile has been verified by the admin.'
      : 'Your profile status has been updated to: $status.',
  author: 'System',
  timeText: 'Just now',
  createdAt: DateTime.now(),
  iconBgColor: status == 'Active'
      ? const Color(0xFF10B981)
      : Colors.blue,
  iconCodePoint: status == 'Active'
      ? Icons.verified_user_rounded.codePoint
      : Icons.info_outline_rounded.codePoint,
),

    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Student profile $status')),
    );
    
    if (status != 'Active' && status != 'Rejected') {
      Navigator.pop(context);
    }
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    IconData icon;
    String label;

    switch (status) {
      case 'Active':
        color = const Color(0xFF10B981);
        icon = Icons.verified_user_rounded;
        label = 'Verified';
        break;
      case 'Rejected':
        color = Colors.red;
        icon = Icons.cancel_rounded;
        label = 'Rejected';
        break;
      case 'Inactive':
        color = Colors.grey;
        icon = Icons.pause_circle_filled_rounded;
        label = 'Inactive';
        break;
      default:
        color = const Color(0xFFF59E0B);
        icon = Icons.access_time_filled_rounded;
        label = 'Verification Pending';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommunicationIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: const Color(0xFF1E293B), size: 20),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFFF6F3D), size: 20),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInterestChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF2563EB),
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, {bool isPercentage = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1E293B),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isPercentage ? const Color(0xFFFF6F3D) : const Color(0xFFFF6F3D),
            ),
          ),
        ],
      ),
    );
  }
}
