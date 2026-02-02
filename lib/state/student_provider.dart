import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Student {
  final String id;
  final String name;
  final String course;
  String status;
  final String statusInfo;
  final String image;
  final String email;
  final String phone;
  final String dob;
  final String gender;
  final String location;
  final String qualification;
  final String university;
  final String passingYear;
  final List<String> interests;
  final int completionPercentage;

  Student({
    required this.id,
    required this.name,
    required this.course,
    required this.status,
    required this.statusInfo,
    required this.image,
    required this.email,
    required this.phone,
    required this.dob,
    required this.gender,
    required this.location,
    required this.qualification,
    required this.university,
    required this.passingYear,
    required this.interests,
    this.completionPercentage = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'course': course,
      'status': status,
      'statusInfo': statusInfo,
      'image': image,
      'email': email,
      'phone': phone,
      'dob': dob,
      'gender': gender,
      'location': location,
      'qualification': qualification,
      'university': university,
      'passingYear': passingYear,
      'interests': interests,
      'completionPercentage': completionPercentage,
    };
  }

  factory Student.fromMap(Map<String, dynamic> map, String docId) {
    return Student(
      id: docId,
      name: map['name'] ?? '',
      course: map['course'] ?? '',
      status: map['status'] ?? 'Pending',
      statusInfo: map['statusInfo'] ?? '',
      image: map['image'] ?? 'https://i.pravatar.cc/150',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      dob: map['dob'] ?? '',
      gender: map['gender'] ?? '',
      location: map['location'] ?? '',
      qualification: map['qualification'] ?? '',
      university: map['university'] ?? '',
      passingYear: map['passingYear'] ?? '',
      interests: List<String>.from(map['interests'] ?? []),
      completionPercentage: map['completionPercentage'] ?? 0,
    );
  }
}

class StudentProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Student> _students = [];

  List<Student> get students => _students;

  StudentProvider() {
    _initRealTimeUpdates();
  }

  void _initRealTimeUpdates() {
    _firestore.collection('students').snapshots().listen((snapshot) {
      _students = snapshot.docs.map((doc) => Student.fromMap(doc.data(), doc.id)).toList();
      notifyListeners();
    });
  }

  Future<void> fetchStudents() async {
    // Relying on real-time listener mostly, but manual fetch if needed
    final snapshot = await _firestore.collection('students').get();
    _students = snapshot.docs.map((doc) => Student.fromMap(doc.data(), doc.id)).toList();
    notifyListeners();
  }

  Future<void> addStudent(Student student) async {
    try {
      await _firestore.collection('students').doc(student.id).set(student.toMap());
    } catch (e) {
      print("Error adding student: $e");
    }
  }

  Future<void> updateStudentStatus(String id, String newStatus) async {
    try {
      await _firestore.collection('students').doc(id).update({'status': newStatus});
    } catch (e) {
      print("Error updating status: $e");
    }
  }

  Future<void> removeStudent(String id) async {
    try {
      await _firestore.collection('students').doc(id).delete();
    } catch (e) {
      print("Error removing student: $e");
    }
  }
}
