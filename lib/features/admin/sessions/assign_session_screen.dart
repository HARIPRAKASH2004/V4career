import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:v4career/state/session_provider.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'dart:async';

class AssignSessionScreen extends StatefulWidget {
  const AssignSessionScreen({super.key});

  @override
  State<AssignSessionScreen> createState() => _AssignSessionScreenState();
}

class _AssignSessionScreenState extends State<AssignSessionScreen> {
  String selectedSessionType = 'Mock Interview';
  String selectedDuration = '45m';
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = const TimeOfDay(hour: 10, minute: 30);
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _interviewerController = TextEditingController();
  final TextEditingController _linkController = TextEditingController();
  
  String? selectedStudentId;
  String selectedStudentName = 'Select a student';
  String selectedStudentImage = 'https://i.pravatar.cc/150';

  @override
  void dispose() {
    _notesController.dispose();
    _interviewerController.dispose();
    _linkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1E293B), size: 16),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Text(
          'Assign Session',
          style: GoogleFonts.poppins(
            color: const Color(0xFF1E293B),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Select Student'),
                  _buildStudentDropdown(),
                  const SizedBox(height: 24),

                  _buildLabel('Assign Interviewer'),
                  _buildInterviewerSearch(),
                  const SizedBox(height: 24),

                  _buildLabel('Session Type'),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _buildSelectableChip('Mock Interview', selectedSessionType == 'Mock Interview'),
                      _buildSelectableChip('Career Counseling', selectedSessionType == 'Career Counseling'),
                      _buildSelectableChip('Resume Review', selectedSessionType == 'Resume Review'),
                    ],
                  ),
                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Date'),
                            _buildPickerField(
                              text: DateFormat('MMM d, yyyy').format(selectedDate),
                              icon: Icons.calendar_month_outlined,
                              onTap: () async {
                                final date = await showDatePicker(
                                  context: context,
                                  initialDate: selectedDate,
                                  firstDate: DateTime.now(),
                                  lastDate: DateTime.now().add(const Duration(days: 90)),
                                );
                                if (date != null) setState(() => selectedDate = date);
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Time'),
                            _buildPickerField(
                              text: selectedTime.format(context),
                              icon: Icons.access_time_rounded,
                              onTap: () async {
                                final time = await showTimePicker(
                                  context: context,
                                  initialTime: selectedTime,
                                );
                                if (time != null) setState(() => selectedTime = time);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  _buildLabel('Duration'),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildDurationChip('30m'),
                      _buildDurationChip('45m'),
                      _buildDurationChip('60m'),
                      _buildDurationChip('90m'),
                    ],
                  ),
                  const SizedBox(height: 24),

                  _buildLabel('Topic / Notes (Optional)'),
                  TextField(
                    controller: _notesController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: 'System design basics for e-commerce application...',
                      hintStyle: GoogleFonts.inter(color: Colors.grey.shade500, fontSize: 13),
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  _buildLabel('Meeting Link'),
                  TextField(
                    controller: _linkController,
                    decoration: InputDecoration(
                      hintText: 'e.g., https://meet.google.com/abc-xyz',
                      hintStyle: GoogleFonts.inter(color: Colors.grey.shade500, fontSize: 13),
                      prefixIcon: const Icon(Icons.link, color: Color(0xFFFF6F3D), size: 20),
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          _buildBottomButton(),
        ],
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF475569),
        ),
      ),
    );
  }

  Widget _buildStudentDropdown() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('users').where('role', isEqualTo: 'user').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const LinearProgressIndicator();
        }
        
        final users = snapshot.data!.docs;
        
        return PopupMenuButton<Map<String, String>>(
          onSelected: (user) {
            setState(() {
              selectedStudentId = user['id'];
              selectedStudentName = user['name'] ?? 'Unknown';
              selectedStudentImage = user['image'] ?? 'https://i.pravatar.cc/150';
            });
          },
          itemBuilder: (context) => users.map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return PopupMenuItem(
              value: {
                'id': doc.id,
                'name': data['name'] ?? 'No Name',
                'image': data['imageUrl'] ?? 'https://i.pravatar.cc/150',
              },
              child: Text(data['name'] ?? 'No Name'),
            );
          }).toList(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage(selectedStudentImage),
                ),
                const SizedBox(width: 12),
                Text(
                  selectedStudentName,
                  style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF1E293B)),
                ),
                const Spacer(),
                const Icon(Icons.expand_more_rounded, color: Colors.grey),
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildInterviewerSearch() {
    return TextField(
      controller: _interviewerController,
      decoration: InputDecoration(
        hintText: 'Search mentor or interviewer...',
        hintStyle: GoogleFonts.inter(color: Colors.grey.shade400, fontSize: 13),
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        suffixIcon: Icon(Icons.search, color: Colors.grey.shade400, size: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
      ),
    );
  }

  Widget _buildSelectableChip(String label, bool isSelected) {
    return GestureDetector(
      onTap: () => setState(() => selectedSessionType = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFF6F3D) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? const Color(0xFFFF6F3D) : Colors.grey.shade200),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : Colors.grey.shade500,
          ),
        ),
      ),
    );
  }

  Widget _buildPickerField({required String text, required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF1E293B))),
            Icon(icon, size: 18, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }

  Widget _buildDurationChip(String duration) {
    bool isSelected = selectedDuration == duration;
    return GestureDetector(
      onTap: () => setState(() => selectedDuration = duration),
      child: Container(
        width: 70,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFF6F3D) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? const Color(0xFFFF6F3D) : Colors.grey.shade200),
        ),
        child: Center(
          child: Text(
            duration,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.grey.shade500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton.icon(
          onPressed: _handleScheduleSession,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6F3D),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 0,
          ),
          icon: const Icon(Icons.check_circle_outline_rounded),
          label: Text(
            'Schedule Session',
            style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ),
    );
  }

  void _handleScheduleSession() {
    if (selectedStudentId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a student first')),
      );
      return;
    }

    // Save to provider
    context.read<SessionProvider>().addSession(Session(
      id: 'SES-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      studentId: selectedStudentId!,
      studentName: selectedStudentName,
      role: selectedSessionType,
      interviewer: _interviewerController.text.isEmpty ? 'TBD' : _interviewerController.text,
      round: selectedSessionType,
      platform: 'Virtual',
      duration: selectedDuration,
      time: selectedTime.format(context),
      date: selectedDate,
      statusColor: const Color(0xFF2563EB),
      status: 'Scheduled',
      imageUrl: selectedStudentImage,
      notes: _notesController.text,
      meetingLink: _linkController.text,
    ));

    // Show confirmation dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle_rounded, color: Color(0xFF10B981), size: 64),
              const SizedBox(height: 24),
              Text(
                'Session Scheduled!',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'The interview slot has been successfully assigned to $selectedStudentName.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(color: Colors.grey.shade600, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );

    // Navigate after 1.5 seconds
    Timer(const Duration(milliseconds: 1500), () {
      Navigator.pop(context); // Close dialog
      Navigator.pop(context); // Go back to sessions page
    });
  }
}
