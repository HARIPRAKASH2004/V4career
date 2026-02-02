import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:v4career/state/session_provider.dart';

class EditSessionScreen extends StatefulWidget {
  final String sessionId;
  const EditSessionScreen({super.key, required this.sessionId});

  @override
  State<EditSessionScreen> createState() => _EditSessionScreenState();
}

class _EditSessionScreenState extends State<EditSessionScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _roundController;
  late TextEditingController _platformController;
  late TextEditingController _durationController;
  late TextEditingController _notesController;
  late TextEditingController _linkController;

  @override
  void initState() {
    super.initState();
    final session = context.read<SessionProvider>().sessions.firstWhere((s) => s.id == widget.sessionId);
    _roundController = TextEditingController(text: session.round);
    _platformController = TextEditingController(text: session.platform);
    _durationController = TextEditingController(text: session.duration);
    _notesController = TextEditingController(text: session.notes);
    _linkController = TextEditingController(text: session.meetingLink);
  }

  @override
  void dispose() {
    _roundController.dispose();
    _platformController.dispose();
    _durationController.dispose();
    _notesController.dispose();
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
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF1E293B)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Edit Session Details',
          style: GoogleFonts.poppins(
            color: const Color(0xFF1E293B),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField('Interview Round', _roundController, Icons.description_outlined),
              const SizedBox(height: 20),
              _buildTextField('Platform', _platformController, Icons.videocam_outlined),
              const SizedBox(height: 20),
              _buildTextField('Duration', _durationController, Icons.timer_outlined),
              const SizedBox(height: 20),
              _buildTextField('Meeting Link', _linkController, Icons.link),
              const SizedBox(height: 20),
              _buildTextField('Session Notes', _notesController, Icons.notes_outlined, maxLines: 5),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<SessionProvider>().updateSessionDetails(
                        widget.sessionId,
                        round: _roundController.text,
                        platform: _platformController.text,
                        duration: _durationController.text,
                        notes: _notesController.text,
                        meetingLink: _linkController.text,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Session details updated successfully')),
                      );
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6F3D),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: Text(
                    'Save Changes',
                    style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, IconData icon, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF64748B),
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: const Color(0xFFFF6F3D), size: 20),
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
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFFF6F3D)),
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
          validator: (value) => value == null || value.isEmpty ? 'Field cannot be empty' : null,
        ),
      ],
    );
  }
}
