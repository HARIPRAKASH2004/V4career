import 'package:flutter/material.dart';

class PlacementAssistanceScreen extends StatelessWidget {
  const PlacementAssistanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Placement Assistance",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("End-to-end placement support for freshers and professionals."),
            SizedBox(height: 20),
            bullet("Personalized career mapping"),
            bullet("Resume & LinkedIn optimization"),
            bullet("Interview preparation"),
            bullet("Placement coordination"),
            Spacer(),
            actionButton("Register for placement assistance"),
          ],
        ),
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
