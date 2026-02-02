import 'package:flutter/material.dart';
import '../registration/registration_success_screen.dart';

const Color kPrimaryColor = Color(0xFFFF6F3D);

class StudentRegistrationScreen extends StatefulWidget {
  const StudentRegistrationScreen({super.key});

  @override
  State<StudentRegistrationScreen> createState() =>
      _StudentRegistrationScreenState();
}

class _StudentRegistrationScreenState
    extends State<StudentRegistrationScreen> {
  String selectedCareer = 'IT / Software';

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
        title: const Text(
          'Student Registration',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// SUBTITLE
              const Text(
                'Tell us a bit about yourself so we can personalize your career guidance.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 20),

              _input('Full Name', 'Enter your full name'),
              _input('Email', 'name@email.com'),
              _input('Mobile Number', '+91 - 00000 00000'),

              const SizedBox(height: 14),

              /// CITY & STATE
              Row(
                children: [
                  Expanded(child: _dropdown('City', 'Select city')),
                  const SizedBox(width: 12),
                  Expanded(child: _dropdown('State', 'Select state')),
                ],
              ),

              const SizedBox(height: 14),

              _input('College / University', 'Your current institution'),

              const SizedBox(height: 14),

              /// COURSE & YEAR
              Row(
                children: [
                  Expanded(child: _dropdown('Course', 'e.g. B.Tech CSE')),
                  const SizedBox(width: 12),
                  Expanded(
                      child: _dropdown(
                          'Graduation Year', 'Select year')),
                ],
              ),

              const SizedBox(height: 20),

              /// CAREER PATH
              const Text(
                'Preferred Career Path',
                style:
                    TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const SizedBox(height: 10),

              Wrap(
                spacing: 10,
                children: [
                  _careerChip('IT / Software'),
                  _careerChip('Core / Mechanical'),
                  _careerChip('Management'),
                  _careerChip('Higher Studies'),
                ],
              ),

              const SizedBox(height: 20),

              /// HELP TEXTAREA
              const Text(
                'How can we help?',
                style:
                    TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const SizedBox(height: 8),

              TextField(
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Share your goals or questions',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        BorderSide(color: Colors.grey.shade300),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// SUBMIT BUTTON
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RegistrationSuccessScreen(
                      serviceName: 'Student Registration',
                      registrationId: 'STU-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
                    ),
                  ),
                );
},

                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Submit Registration',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              /// TERMS
              Center(
                child: Text.rich(
                  TextSpan(
                    text: 'By submitting, you agree to our ',
                    style:
                        const TextStyle(fontSize: 11, color: Colors.grey),
                    children: [
                      TextSpan(
                        text: 'Terms',
                        style: TextStyle(
                            color: kPrimaryColor,
                            fontWeight: FontWeight.w500),
                      ),
                      const TextSpan(text: ' and '),
                      TextSpan(
                        text: 'Privacy Policy',
                        style: TextStyle(
                            color: kPrimaryColor,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ---------- REUSABLE WIDGETS ----------

  Widget _input(String label, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style:
                  const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dropdown(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(hint,
                  style:
                      const TextStyle(color: Colors.black54)),
              const Icon(Icons.keyboard_arrow_down),
            ],
          ),
        ),
      ],
    );
  }

  Widget _careerChip(String title) {
    final bool selected = selectedCareer == title;

    return ChoiceChip(
      label: Text(title),
      selected: selected,
      onSelected: (_) {
        setState(() => selectedCareer = title);
      },
      selectedColor: kPrimaryColor,
      backgroundColor: Colors.grey.shade200,
      labelStyle: TextStyle(
        color: selected ? Colors.white : Colors.black,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
