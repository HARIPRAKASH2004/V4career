import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Session {
  final String id;
  final String studentId;
  final String studentName;
  final String role;
  final String interviewer;
  final String round;
  final String platform;
  final String duration;
  final String time;
  final DateTime date;
  final Color statusColor;
  final String status;
  final String imageUrl;
  final String notes;
  final String meetingLink;

  Session({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.role,
    required this.interviewer,
    required this.round,
    required this.platform,
    required this.duration,
    required this.time,
    required this.date,
    required this.statusColor,
    required this.status,
    required this.imageUrl,
    this.notes = "No notes available for this session.",
    this.meetingLink = "",
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'studentId': studentId,
      'studentName': studentName,
      'role': role,
      'interviewer': interviewer,
      'round': round,
      'platform': platform,
      'duration': duration,
      'time': time,
      'date': date.toIso8601String(),
      'status': status,
      'imageUrl': imageUrl,
      'notes': notes,
      'meetingLink': meetingLink,
    };
  }

  factory Session.fromMap(Map<String, dynamic> map, String docId) {
    return Session(
      id: docId,
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      role: map['role'] ?? '',
      interviewer: map['interviewer'] ?? '',
      round: map['round'] ?? '',
      platform: map['platform'] ?? '',
      duration: map['duration'] ?? '',
      time: map['time'] ?? '',
      date: map['date'] != null ? DateTime.parse(map['date']) : DateTime.now(),
      status: map['status'] ?? 'Pending',
      statusColor: _getStatusColorStatic(map['status'] ?? 'Pending'),
      imageUrl: map['imageUrl'] ?? 'https://i.pravatar.cc/150',
      notes: map['notes'] ?? '',
      meetingLink: map['meetingLink'] ?? '',
    );
  }

  static Color _getStatusColorStatic(String status) {
    switch (status) {
      case 'Scheduled': return const Color(0xFF2563EB);
      case 'Live now': return const Color(0xFF8B5CF6);
      case 'Done': return const Color(0xFF10B981);
      case 'Cancelled': return const Color(0xFFEF4444);
      default: return const Color(0xFFF59E0B);
    }
  }

  Session copyWith({
    String? status,
    Color? statusColor,
    String? notes,
    String? time,
    DateTime? date,
    String? round,
    String? platform,
    String? duration,
    String? meetingLink,
  }) {
    return Session(
      id: id,
      studentId: studentId,
      studentName: studentName,
      role: role,
      interviewer: interviewer,
      round: round ?? this.round,
      platform: platform ?? this.platform,
      duration: duration ?? this.duration,
      time: time ?? this.time,
      date: date ?? this.date,
      statusColor: statusColor ?? this.statusColor,
      status: status ?? this.status,
      imageUrl: imageUrl,
      notes: notes ?? this.notes,
      meetingLink: meetingLink ?? this.meetingLink,
    );
  }
}

class SessionProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Session> _sessions = [];

  List<Session> get sessions => _sessions;

  SessionProvider() {
    _initRealTimeUpdates();
  }

  void _initRealTimeUpdates() {
    _firestore.collection('sessions').snapshots().listen((snapshot) {
      _sessions = snapshot.docs.map((doc) => Session.fromMap(doc.data(), doc.id)).toList();
      notifyListeners();
    });
  }

  Future<void> fetchSessions() async {
    final snapshot = await _firestore.collection('sessions').get();
    _sessions = snapshot.docs.map((doc) => Session.fromMap(doc.data(), doc.id)).toList();
    notifyListeners();
  }

  Future<void> updateSessionStatus(String id, String newStatus, Color newColor) async {
    try {
      await _firestore.collection('sessions').doc(id).update({'status': newStatus});
    } catch (e) {
      print("Error updating session status: $e");
    }
  }

  Future<void> cancelSession(String id) async {
    await updateSessionStatus(id, "Cancelled", const Color(0xFFEF4444));
  }

  Future<void> completeSession(String id) async {
    await updateSessionStatus(id, "Done", const Color(0xFF10B981));
  }

  Future<void> rescheduleSession(String id, DateTime newDate, String newTime) async {
    try {
      await _firestore.collection('sessions').doc(id).update({
        'date': newDate.toIso8601String(),
        'time': newTime,
        'status': "Scheduled",
      });
    } catch (e) {
      print("Error rescheduling session: $e");
    }
  }

  Future<void> updateSessionDetails(String id, {String? round, String? platform, String? duration, String? notes, String? meetingLink}) async {
    try {
      Map<String, dynamic> updates = {};
      if (round != null) updates['round'] = round;
      if (platform != null) updates['platform'] = platform;
      if (duration != null) updates['duration'] = duration;
      if (notes != null) updates['notes'] = notes;
      if (meetingLink != null) updates['meetingLink'] = meetingLink;
      
      await _firestore.collection('sessions').doc(id).update(updates);
    } catch (e) {
      print("Error updating details: $e");
    }
  }

  Future<void> addSession(Session session) async {
    try {
      await _firestore.collection('sessions').doc(session.id).set(session.toMap());
    } catch (e) {
      print("Error adding session: $e");
    }
  }
}

