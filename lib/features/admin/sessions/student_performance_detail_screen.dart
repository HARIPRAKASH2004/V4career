import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:v4career/state/performance_provider.dart';

class StudentPerformanceDetailScreen extends StatelessWidget {
  final StudentPerformance student;
  const StudentPerformanceDetailScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1E293B)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Student Report',
          style: GoogleFonts.poppins(color: const Color(0xFF1E293B), fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: student.statusColor.withOpacity(0.1),
                  child: Text(student.name[0], style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: student.statusColor)),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(student.name, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
                      Text(student.role, style: GoogleFonts.inter(color: Colors.grey.shade500)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: student.statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    student.score.toString(),
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: student.statusColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            _buildSectionTitle('Skill Competency'),
            const SizedBox(height: 16),
            ...student.skills.entries.map((e) => _buildSkillRow(e.key, e.value)).toList(),
            const SizedBox(height: 40),
            _buildSectionTitle('Recent Feedback'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Text(
                "Student shows great potential in technical areas but needs to work on confidence during behavioral rounds. Communication is clear and concise.",
                style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF475569), height: 1.6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E293B)),
    );
  }

  Widget _buildSkillRow(String title, double level) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
              Text('${(level * 100).toInt()}%', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: level,
              backgroundColor: Colors.grey.shade100,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFF6F3D)),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}
