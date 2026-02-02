import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/foundation.dart';

class ReportsListScreen extends StatefulWidget {
  const ReportsListScreen({super.key});

  @override
  State<ReportsListScreen> createState() => _ReportsListScreenState();
}

class _ReportsListScreenState extends State<ReportsListScreen> {
  bool _isDownloading = false;

  final List<Map<String, String>> _reports = [
    {'title': 'Annual Performance 2023.pdf', 'date': 'Dec 2023', 'size': '4.5 MB'},
    {'title': 'Monthly Attendance Jan.pdf', 'date': 'Jan 2024', 'size': '2.4 MB'},
    {'title': 'User Feedback Summary.pdf', 'date': 'Dec 2023', 'size': '840 KB'},
    {'title': 'Revenue Analysis Q4.xlsx', 'date': 'Jan 2024', 'size': '1.2 MB'},
    {'title': 'Service Enrollment Data.pdf', 'date': 'Jan 2024', 'size': '3.1 MB'},
    {'title': 'Placement Success Report.pdf', 'date': 'Nov 2023', 'size': '2.8 MB'},
  ];

  Future<void> _downloadReport(String fileName) async {
    setState(() => _isDownloading = true);
    try {
      await Future.delayed(const Duration(seconds: 1));
      
      if (kIsWeb) {
        // Handle web download (simulation)
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Download started for $fileName (Web Simulation)'), backgroundColor: Colors.blue),
          );
        }
      } else {
        // Mobile/Desktop handling (using late import or specific package)
        // For now, let's just simulate as well to avoid compilation issues
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Download started for $fileName'), backgroundColor: Colors.green),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isDownloading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'All Reports',
          style: GoogleFonts.poppins(color: const Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _reports.length,
        itemBuilder: (context, index) {
          final report = _reports[index];
          return _buildReportCard(report);
        },
      ),
    );
  }

  Widget _buildReportCard(Map<String, String> report) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFFF6F3D).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(
              report['title']!.endsWith('.xlsx') ? Icons.table_chart_outlined : Icons.description_outlined,
              color: const Color(0xFFFF6F3D),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(report['title']!, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text('${report['date']} • ${report['size']}', style: GoogleFonts.inter(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.download_rounded, color: Color(0xFF64748B)),
            onPressed: () => _downloadReport(report['title']!),
          ),
        ],
      ),
    );
  }
}
