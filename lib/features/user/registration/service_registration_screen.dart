import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../config/app_colors.dart';
import '../../../../state/session_provider.dart';
import 'registration_success_screen.dart';


class ServiceRegistrationScreen extends StatefulWidget {
  final String serviceName;

  const ServiceRegistrationScreen({
    super.key,
    required this.serviceName,
  });

  @override
  State<ServiceRegistrationScreen> createState() =>
      _ServiceRegistrationScreenState();
}

class _ServiceRegistrationScreenState extends State<ServiceRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _requirementsController = TextEditingController();
  String selectedTimeSlot = 'Morning (9AM - 12PM)';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _requirementsController.dispose();
    super.dispose();
  }

  void _submitRegistration() {
    if (_formKey.currentState?.validate() ?? false) {
      final registrationId = 'REG-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
      
      final currentUser = FirebaseAuth.instance.currentUser;
      final newSession = Session(
        id: registrationId,
        studentId: currentUser?.uid ?? 'unknown',
        studentName: _nameController.text.trim(),
        role: widget.serviceName, // Using Service Name as Role/Topic
        interviewer: "To be assigned",
        round: "Registration",
        platform: "Online",
        duration: "TBD",
        time: selectedTimeSlot,
        date: DateTime.now(), // Or calculate next available slot
        statusColor: const Color(0xFFF59E0B), // Amber for Pending
        status: "Pending",
        imageUrl: "https://i.pravatar.cc/150?u=${registrationId}",
        notes: _requirementsController.text.trim(),
        meetingLink: "",
      );

      // Store in Provider (Mock Database)
      context.read<SessionProvider>().addSession(newSession);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RegistrationSuccessScreen(
            serviceName: widget.serviceName,
            registrationId: registrationId,
          ),
        ),
      );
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
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Register for ${widget.serviceName}',
          style: const TextStyle(color: Colors.black, fontSize: 16),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: DefaultTextStyle(
              style: const TextStyle(fontFamily: 'Roboto'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                /// SUBTITLE
                Text(
                  'Book your slot for ${widget.serviceName}. Our experts will get in touch with you shortly.',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 24),

                _input('Full Name', 'Enter your full name', controller: _nameController),
                _input('Email', 'name@email.com', keyboardType: TextInputType.emailAddress, controller: _emailController),
                _input('Mobile Number', '+91 - 00000 00000', keyboardType: TextInputType.phone, controller: _mobileController),

                const SizedBox(height: 14),

                /// Time Slots (Contextual)
                const Text(
                  'Preferred Time Slot',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Colors.black),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _timeSlotChip('Morning (9AM - 12PM)'),
                    _timeSlotChip('Afternoon (2PM - 5PM)'),
                    _timeSlotChip('Evening (6PM - 9PM)'),
                  ],
                ),

                const SizedBox(height: 24),
                
                _input('Specific Requirements', 'Any specific areas you want to focus on?', maxLines: 3, controller: _requirementsController),

                const SizedBox(height: 30),

                /// SUBMIT BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _submitRegistration,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      shadowColor: AppColors.primary.withOpacity(0.4),
                      elevation: 8,
                    ),
                    child: const Text(
                      'Register Now',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    ),);
  }



  Widget _input(String label, String hint, {int maxLines = 1, TextInputType? keyboardType, required TextEditingController controller}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black)),
          const SizedBox(height: 8),
          TextFormField(  // Changed to TextFormField for validation
            controller: controller,
            maxLines: maxLines,
            keyboardType: keyboardType,
            validator: (value) => value == null || value.isEmpty ? 'This field is required' : null,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
              filled: true,
              fillColor: Colors.grey.shade50,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade200),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade200),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _timeSlotChip(String title) {
    final bool selected = selectedTimeSlot == title;

    return ChoiceChip(
      label: Text(title),
      selected: selected,
      onSelected: (_) {
        setState(() => selectedTimeSlot = title);
      },
      selectedColor: AppColors.primary.withOpacity(0.1),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: selected ? AppColors.primary : Colors.grey.shade300,
        ),
      ),
      labelStyle: TextStyle(
        color: selected ? AppColors.primary : Colors.black,
        fontWeight: FontWeight.w500,
        fontSize: 12,
      ),
      showCheckmark: false,
    );
  }


}
