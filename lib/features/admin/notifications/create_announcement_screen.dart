import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CreateAnnouncementScreen extends StatefulWidget {
  final String? initialTitle;
  final String? initialContent;
  final bool initialPinned;

  const CreateAnnouncementScreen({
    super.key,
    this.initialTitle,
    this.initialContent,
    this.initialPinned = false,
  });

  @override
  State<CreateAnnouncementScreen> createState() => _CreateAnnouncementScreenState();
}

class _CreateAnnouncementScreenState extends State<CreateAnnouncementScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late bool _pinAnnouncement;
  String _targetAudience = 'All Users';

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle);
    _contentController = TextEditingController(text: widget.initialContent);
    _pinAnnouncement = widget.initialPinned;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF1E293B)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'New Announcement',
          style: GoogleFonts.poppins(
            color: const Color(0xFF1E293B),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _submit,
            child: Text(
              'Post',
              style: GoogleFonts.inter(
                color: const Color(0xFFFF6F3D),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Audience Selector
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _targetAudience,
                  icon: const Icon(Icons.arrow_drop_down_rounded),
                  style: GoogleFonts.inter(
                    color: const Color(0xFF1E293B),
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  onChanged: (String? newValue) {
                    setState(() {
                      _targetAudience = newValue!;
                    });
                  },
                  items: <String>['All Users', 'Students Only', 'Premium Users']
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Title Input
            TextField(
              controller: _titleController,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
              decoration: InputDecoration(
                hintText: 'Announcement Title',
                hintStyle: TextStyle(color: Colors.grey.shade300),
                border: InputBorder.none,
              ),
            ),
            const Divider(height: 32),

            // Content Input
            TextField(
              controller: _contentController,
              maxLines: null,
              style: GoogleFonts.inter(
                fontSize: 16,
                color: const Color(0xFF475569),
                height: 1.6,
              ),
              decoration: InputDecoration(
                hintText: 'Share an update with your community...',
                hintStyle: TextStyle(color: Colors.grey.shade300),
                border: InputBorder.none,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          left: 24,
          right: 24,
          top: 16,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade100)),
        ),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.image_outlined, color: Color(0xFF64748B)),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.attach_file_rounded, color: Color(0xFF64748B)),
              onPressed: () {},
            ),
            const Spacer(),
            Row(
              children: [
                Text(
                  'Pin to top',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: const Color(0xFF64748B),
                  ),
                ),
                Switch(
                  value: _pinAnnouncement,
                  onChanged: (val) => setState(() => _pinAnnouncement = val),
                  activeColor: const Color(0xFFFF6F3D),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _submit() {
    if (_titleController.text.trim().isEmpty || _contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both title and content')),
      );
      return;
    }

    // Navigation back with success
    Navigator.pop(context, {
      'title': _titleController.text.trim(),
      'content': _contentController.text.trim(),
      'isPinned': _pinAnnouncement,
      'audience': _targetAudience,
      'time': 'Just now',
    });
  }
}
