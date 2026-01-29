import 'package:flutter/material.dart';

class MockInterviewScreen extends StatelessWidget {
  const MockInterviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      body: Column(
        children: [
          Image.asset("assets/mock.jpg"),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("INTERVIEW MOCKUPS",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                bullet("1:1 Mock Interview"),
                bullet("HR & Technical Rounds"),
                bullet("Detailed Feedback"),
                bullet("Session Recording Access"),
                SizedBox(height: 20),
                actionButton("Book Mock Interview"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget bullet(String text) => ListTile(
        leading: Icon(Icons.check_circle, color: Color(0xFFFF6F3D)),
        title: Text(text),
        dense: true,
      );

  Widget actionButton(String text) => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFF6F3D)),
          onPressed: () {},
          child: Text(text),
        ),
      );
}
