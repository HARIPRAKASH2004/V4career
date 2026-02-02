import 'package:flutter/material.dart';

class PerformanceSkill {
  final String title;
  final double level; // 0.0 to 1.0
  final Color color;
  final String description;

  PerformanceSkill({
    required this.title,
    required this.level,
    required this.color,
    this.description = "No description available.",
  });
}

class StudentPerformance {
  final String id;
  final String name;
  final String role;
  final double score;
  final String status;
  final Color statusColor;
  final Map<String, double> skills; // title: score

  StudentPerformance({
    required this.id,
    required this.name,
    required this.role,
    required this.score,
    required this.status,
    required this.statusColor,
    required this.skills,
  });
}

class PerformanceProvider extends ChangeNotifier {
  String _selectedPeriod = 'Monthly';
  String get selectedPeriod => _selectedPeriod;

  final List<PerformanceSkill> _skills = [
    PerformanceSkill(title: 'Technical Knowledge', level: 0.78, color: Colors.blue, description: "Includes algorithm efficiency, data structures, and domain-specific knowledge."),
    PerformanceSkill(title: 'Communication', level: 0.92, color: Colors.orange, description: "Clarity of speech, ability to explain complex concepts, and active listening."),
    PerformanceSkill(title: 'Problem Solving', level: 0.85, color: Colors.green, description: "Ability to break down problems and find optimal solutions under pressure."),
    PerformanceSkill(title: 'Confidence', level: 0.81, color: Colors.purple, description: "Body language, conviction in answers, and overall composure."),
  ];

  final List<StudentPerformance> _students = [
    StudentPerformance(
      id: 'STU-001',
      name: 'Ananya Gupta',
      role: 'Product Designer',
      score: 9.2,
      status: 'Excellent',
      statusColor: Colors.green,
      skills: {'Technical': 0.88, 'Communication': 0.95, 'Problem Solving': 0.90, 'Confidence': 0.94},
    ),
    StudentPerformance(
      id: 'STU-002',
      name: 'Arjun Singh',
      role: 'Frontend Dev',
      score: 7.8,
      status: 'Good',
      statusColor: Colors.blue,
      skills: {'Technical': 0.80, 'Communication': 0.75, 'Problem Solving': 0.78, 'Confidence': 0.82},
    ),
    StudentPerformance(
      id: 'STU-003',
      name: 'Priya Sharma',
      role: 'Data Analyst',
      score: 8.5,
      status: 'Very Good',
      statusColor: Colors.orange,
      skills: {'Technical': 0.84, 'Communication': 0.88, 'Problem Solving': 0.82, 'Confidence': 0.86},
    ),
    StudentPerformance(
      id: 'STU-004',
      name: 'Rohit Verma',
      role: 'Backend Dev',
      score: 6.4,
      status: 'Needs Improvement',
      statusColor: Colors.red,
      skills: {'Technical': 0.60, 'Communication': 0.65, 'Problem Solving': 0.62, 'Confidence': 0.70},
    ),
  ];

  List<PerformanceSkill> get skills => _skills;
  List<StudentPerformance> get students => _students;

  void setPeriod(String period) {
    _selectedPeriod = period;
    // In a real app, we would fetch new data here
    notifyListeners();
  }
}
