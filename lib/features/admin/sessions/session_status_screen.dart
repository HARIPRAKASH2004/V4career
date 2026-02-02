import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:v4career/state/session_provider.dart';
import 'reschedule_session_screen.dart';
import 'edit_session_screen.dart';
import 'package:intl/intl.dart';

class SessionStatusScreen extends StatelessWidget {
  final String sessionId;
  const SessionStatusScreen({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context) {
    final sessionProvider = context.watch<SessionProvider>();
    final session = sessionProvider.sessions.firstWhere((s) => s.id == sessionId, 
      orElse: () => sessionProvider.sessions.first);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          'Session Status',
          style: GoogleFonts.poppins(
            color: const Color(0xFF1E293B),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMainInfoCard(context, session),
            const SizedBox(height: 32),
            _buildSectionLabel('PARTICIPANTS'),
            _buildParticipantCard(
              context: context,
              name: session.studentName,
              role: 'Student • ${session.role}',
              imageUrl: session.imageUrl,
              trailing: const Icon(Icons.chevron_right_rounded, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            _buildParticipantCard(
              context: context,
              name: session.interviewer.split(' • ')[0],
              role: 'Interviewer • ${session.interviewer.split(' • ').length > 1 ? session.interviewer.split(' • ')[1] : 'Lead'}',
              imageUrl: 'https://i.pravatar.cc/150?u=interviewer',
              trailing: IconButton(
                icon: const Icon(Icons.email_outlined, color: Colors.grey, size: 20),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Opening email composer...')),
                  );
                },
              ),
            ),
            const SizedBox(height: 32),
            _buildSectionLabel('SESSION NOTES'),
            _buildNotesBox(session.notes),
            const SizedBox(height: 32),
            _buildSectionLabel('MANAGE SESSION'),
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RescheduleSessionScreen(sessionId: session.id)),
                      );
                    },
                    label: 'Reschedule',
                    icon: Icons.calendar_today_outlined,
                    color: const Color(0xFFFF6F3D),
                    isOutlined: true,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildActionButton(
                    onTap: () {
                      sessionProvider.cancelSession(session.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Session cancelled')),
                      );
                      Navigator.pop(context);
                    },
                    label: 'Cancel Session',
                    icon: Icons.cancel_outlined,
                    color: const Color(0xFFEF4444),
                    isOutlined: false,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: _buildFooterButton(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => EditSessionScreen(sessionId: session.id)),
                      );
                    },
                    label: 'Edit Details',
                    color: Colors.white,
                    textColor: const Color(0xFF1E293B),
                    isOutlined: true,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildFooterButton(
                    onTap: () {
                      sessionProvider.completeSession(session.id);
                       ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Session marked as complete')),
                      );
                      Navigator.pop(context);
                    },
                    label: 'Mark Complete',
                    color: const Color(0xFFFF6F3D),
                    textColor: Colors.white,
                    isOutlined: false,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF64748B),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildMainInfoCard(BuildContext context, Session session) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mock Interview',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                  Text(
                    'ID: #${session.id}',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: session.statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  session.status,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: session.statusColor,
                  ),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(color: Color(0xFFF1F5F9)),
          ),
          _buildInfoRow(
            icon: Icons.calendar_today_outlined,
            title: DateFormat('EEEE, MMM d, yyyy').format(session.date),
            subtitle: '${session.time} (${session.duration})',
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildInfoRow(
                  onCopyTap: () {
                     ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Link copied to clipboard')),
                      );
                  },
                  icon: Icons.videocam_outlined,
                  title: session.platform,
                  subtitle: session.meetingLink.isNotEmpty ? session.meetingLink : '${session.platform.toLowerCase()}.google.com/abc-xyz',
                  hasCopy: true,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF6F3D).withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    )
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Joining ${session.platform} meeting at ${session.meetingLink}...')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6F3D),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                  child: Text(
                    'Join',
                    style: GoogleFonts.inter(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({required IconData icon, required String title, required String subtitle, bool hasCopy = false, VoidCallback? onCopyTap}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: const Color(0xFF64748B)),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                ),
              ),
              Row(
                children: [
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  if (hasCopy) ...[
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: onCopyTap,
                      child: const Icon(Icons.copy_rounded, size: 14, color: Colors.grey),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildParticipantCard({required BuildContext context, required String name, required String role, required String imageUrl, required Widget trailing}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                Text(
                  role,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _buildNotesBox(String notes) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Text(
        notes,
        style: GoogleFonts.inter(
          fontSize: 13,
          color: const Color(0xFF475569),
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildActionButton({required String label, required IconData icon, required Color color, required bool isOutlined, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 70,
        decoration: BoxDecoration(
          color: isOutlined ? Colors.white : color,
          borderRadius: BorderRadius.circular(12),
          border: isOutlined ? Border.all(color: color.withOpacity(0.2)) : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isOutlined ? color : Colors.white, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isOutlined ? color : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterButton({required String label, required Color color, required Color textColor, required bool isOutlined, required VoidCallback onTap}) {
    return SizedBox(
      height: 50,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isOutlined ? BorderSide(color: Colors.grey.shade200) : BorderSide.none,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
