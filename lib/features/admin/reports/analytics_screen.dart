import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/foundation.dart';
import 'reports_list_screen.dart';

class AnalyticsScreen extends StatefulWidget {
  final bool isEmbedded;
  const AnalyticsScreen({super.key, this.isEmbedded = false});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  int _selectedTab = 0;
  bool _isDownloading = false;

  Future<void> _downloadReport(String fileName) async {
    setState(() => _isDownloading = true);
    
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));
      
      if (kIsWeb) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Report $fileName generated and downloaded (Web)'),
              backgroundColor: Colors.blue,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } else {
        // Placeholder for mobile/desktop
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Report $fileName saved successfully'),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error downloading report: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isDownloading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: widget.isEmbedded 
          ? null 
          : IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
        title: Text(
          'Analytics & Reports',
          style: GoogleFonts.poppins(
            color: const Color(0xFF1E293B),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          if (_isDownloading)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFFFF6F3D))),
            )
          else
            IconButton(
              icon: const Icon(Icons.file_download_outlined, color: Colors.black),
              onPressed: () => _downloadReport('Full_Analytics_Report_${DateTime.now().millisecondsSinceEpoch}.pdf'),
            ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                _buildTab('Overview', 0),
                const SizedBox(width: 8),
                _buildTab('Engagement', 1),
                const SizedBox(width: 8),
                _buildTab('Performance', 2),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: _buildSelectedTabContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedTabContent() {
    switch (_selectedTab) {
      case 0:
        return _buildOverviewTab();
      case 1:
        return _buildEngagementTab();
      case 2:
        return _buildPerformanceTab();
      default:
        return _buildOverviewTab();
    }
  }

  Widget _buildOverviewTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.2,
          children: [
            _buildStatCard(
              icon: Icons.people_outline_rounded,
              label: 'Total Students',
              value: '1,248',
              trend: '+12% vs last month',
              trendColor: Colors.green,
            ),
            _buildStatCard(
              icon: Icons.check_circle_outline_rounded,
              label: 'Completion Rate',
              value: '86%',
              trend: '+4% vs last month',
              trendColor: Colors.green,
            ),
            _buildStatCard(
              icon: Icons.calendar_today_outlined,
              label: 'Sessions Booked',
              value: '342',
              trend: '-2% vs last month',
              trendColor: Colors.red,
            ),
            _buildStatCard(
              icon: Icons.star_outline_rounded,
              label: 'Avg Feedback',
              value: '4.8',
              trend: 'Stable',
              trendColor: Colors.green,
            ),
          ],
        ),
        const SizedBox(height: 32),
        _buildSectionHeader('Enrollment Trends', 'Last 6 Months'),
        const SizedBox(height: 24),
        SizedBox(
          height: 150,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildBar('Aug', 0.4),
              _buildBar('Sep', 0.6),
              _buildBar('Oct', 0.5),
              _buildBar('Nov', 0.8),
              _buildBar('Dec', 0.7),
              _buildBar('Jan', 0.9, isSelected: true),
            ],
          ),
        ),
        const SizedBox(height: 32),
        _buildSectionHeader('Popular Services', ''),
        const SizedBox(height: 20),
        _buildServiceProgress('Resume Building', 0.45, '45%', const Color(0xFFFF6F3D)),
        _buildServiceProgress('Mock Interviews', 0.30, '30%', const Color(0xFF10B981)),
        _buildServiceProgress('Upskilling Programs', 0.15, '15%', const Color(0xFFF59E0B)),
        _buildServiceProgress('Placement Assistance', 0.10, '10%', const Color(0xFF6366F1)),
        const SizedBox(height: 32),
        _buildSectionHeader('Recent Reports', 'View All'),
        const SizedBox(height: 16),
        _buildReportItem(
          title: 'Monthly Attendance.pdf',
          subtitle: 'Jan 2024 • 2.4 MB',
          iconColor: const Color(0xFFFF6F3D),
        ),
        _buildReportItem(
          title: 'User Feedback Summary.pdf',
          subtitle: 'Dec 2023 • 840 KB',
          iconColor: const Color(0xFFFF6F3D),
        ),
      ],
    );
  }

  Widget _buildEngagementTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Active Users', 'Dynamic'),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: Column(
            children: [
              _buildEngagementRow('Daily Active Users', '842', 0.8),
              const Divider(height: 32),
              _buildEngagementRow('Weekly Active Users', '2,450', 0.6),
              const Divider(height: 32),
              _buildEngagementRow('Monthly Active Users', '4,890', 0.9),
            ],
          ),
        ),
        const SizedBox(height: 32),
        _buildSectionHeader('Peak Hours', 'Live Tracking'),
        const SizedBox(height: 16),
        SizedBox(
          height: 120,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildSmallBar('9AM', 0.3),
              _buildSmallBar('12PM', 0.8),
              _buildSmallBar('3PM', 0.5),
              _buildSmallBar('6PM', 0.9),
              _buildSmallBar('9PM', 0.4),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPerformanceTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Key Performance Indicators', ''),
        const SizedBox(height: 16),
        _buildKPICard('Success Rate', '92%', Icons.check_circle_outline, Colors.green),
        const SizedBox(height: 12),
        _buildKPICard('Average Response Time', '4.2 hrs', Icons.timer_outlined, Colors.blue),
        const SizedBox(height: 12),
        _buildKPICard('Student Satisfaction', '4.9/5', Icons.sentiment_very_satisfied, Colors.orange),
        const SizedBox(height: 32),
        _buildSectionHeader('Regional Success', ''),
        const SizedBox(height: 16),
        _buildRegionStat('North India', '88%', Colors.orange),
        _buildRegionStat('South India', '94%', Colors.green),
        _buildRegionStat('West India', '82%', Colors.blue),
        _buildRegionStat('East India', '79%', Colors.red),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E293B)),
        ),
        if (action.isNotEmpty)
          GestureDetector(
            onTap: () {
              if (action == 'View All') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ReportsListScreen()),
                );
              }
            },
            child: Text(
              action,
              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: const Color(0xFFFF6F3D)),
            ),
          ),
      ],
    );
  }

  Widget _buildTab(String label, int index) {
    bool isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFF6F3D) : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: isSelected ? null : Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : const Color(0xFF64748B),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({required IconData icon, required String label, required String value, required String trend, required Color trendColor}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, size: 20, color: const Color(0xFF64748B)),
          Text(value, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: const Color(0xFF1E293B))),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF64748B), fontWeight: FontWeight.w500)),
              const SizedBox(height: 4),
              Text(trend, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: trendColor)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBar(String month, double heightFactor, {bool isSelected = false}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 40,
          height: 100 * heightFactor,
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFF6F3D) : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(height: 8),
        Text(month, style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF64748B), fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildSmallBar(String time, double height) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 30,
          height: 80 * height,
          decoration: BoxDecoration(color: const Color(0xFF3B82F6).withOpacity(0.1 + height * 0.4), borderRadius: BorderRadius.circular(6)),
        ),
        const SizedBox(height: 8),
        Text(time, style: GoogleFonts.inter(fontSize: 9, color: Colors.grey)),
      ],
    );
  }

  Widget _buildServiceProgress(String title, double progress, String percentage, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF1E293B))),
              Text(percentage, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: color)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: const Color(0xFFF1F5F9),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEngagementRow(String label, String value, double percent) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.inter(fontWeight: FontWeight.w500, color: const Color(0xFF475569))),
        Row(
          children: [
            Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(width: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(2)),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: percent,
                child: Container(decoration: BoxDecoration(color: const Color(0xFFFF6F3D), borderRadius: BorderRadius.circular(2))),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildKPICard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color)),
          const SizedBox(width: 16),
          Expanded(child: Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: const Color(0xFF475569)))),
          Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildRegionStat(String region, String rate, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 12),
          Text(region, style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
          const Spacer(),
          Text(rate, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildReportItem({required String title, required String subtitle, required Color iconColor}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.description_outlined, color: iconColor, size: 20)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: const Color(0xFF1E293B))),
                Text(subtitle, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF64748B))),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.cloud_download_outlined, color: Color(0xFF64748B), size: 20),
            onPressed: () => _downloadReport(title),
          ),
        ],
      ),
    );
  }
}
