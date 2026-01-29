import 'package:flutter/material.dart';

class ResumeBuildingScreen extends StatelessWidget {
  const ResumeBuildingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset("assets/resume.jpg"),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("RESUME BUILDING",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  bullet("Overview Session – 30 mins"),
                  bullet("Industry Experts Consultation"),
                  bullet("Updated CV – Walkthrough"),
                  bullet("2 Job Referrals"),
                  bullet("ATS Friendly"),
                  SizedBox(height: 20),
                  registerButton("Register for Resume Building"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget bullet(String text) {
    return ListTile(
      leading: Icon(Icons.check_circle, color: Color(0xFFFF6F3D)),
      title: Text(text),
      dense: true,
    );
  }

  Widget registerButton(String text) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFFF6F3D),
          padding: EdgeInsets.symmetric(vertical: 14),
        ),
        onPressed: () {},
        child: Text(text),
      ),
    );
  }
}
