import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:v4career/state/performance_provider.dart';

class SkillDetailScreen extends StatelessWidget {
  final PerformanceSkill skill;
  const SkillDetailScreen({super.key, required this.skill});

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
          skill.title,
          style: GoogleFonts.poppins(color: const Color(0xFF1E293B), fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: skill.color.withOpacity(0.05),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: skill.color.withOpacity(0.1)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Global Proficiency',
                        style: GoogleFonts.inter(fontSize: 14, color: Colors.grey.shade600),
                      ),
                      Text(
                        '${(skill.level * 100).toInt()}%',
                        style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: skill.color),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: skill.level,
                      backgroundColor: skill.color.withOpacity(0.1),
                      valueColor: AlwaysStoppedAnimation<Color>(skill.color),
                      minHeight: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _buildSectionTitle('About this skill'),
            const SizedBox(height: 12),
            Text(
              skill.description,
              style: GoogleFonts.inter(fontSize: 14, color: Colors.grey.shade600, height: 1.6),
            ),
            const SizedBox(height: 32),
            _buildSectionTitle('Growth Analysis'),
            const SizedBox(height: 16),
            _buildGrowthBox('Week 1', '+2.4%', Colors.green),
            _buildGrowthBox('Week 2', '+1.8%', Colors.green),
            _buildGrowthBox('Week 3', '-0.5%', Colors.red),
            _buildGrowthBox('Week 4', '+3.2%', Colors.green),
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

  Widget _buildGrowthBox(String week, String change, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(week, style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
          Text(change, style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}
