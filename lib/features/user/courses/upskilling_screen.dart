import 'package:flutter/material.dart';

class UpskillingScreen extends StatelessWidget {
  const UpskillingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Upskilling Programs",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            courseTile("Artificial Intelligence"),
            courseTile("AI Architecture"),
            courseTile("Data Science"),
            courseTile("Full Stack Dev"),
            Spacer(),
            actionButton("Explore All Courses"),
          ],
        ),
      ),
    );
  }

  Widget courseTile(String title) => Card(
        child: ListTile(
          leading: Icon(Icons.school, color: Color(0xFFFF6F3D)),
          title: Text(title),
          trailing: Icon(Icons.arrow_forward_ios, size: 16),
        ),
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
