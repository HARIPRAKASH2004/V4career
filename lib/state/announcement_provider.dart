import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Announcement {
  final String id;
  final String title;
  final String content;
  final String author;
  final String timeText;
  final DateTime createdAt;
  final bool isPinned;
  final bool isDraft;
  final Color iconBgColor;
  final int iconCodePoint;

  Announcement({
    required this.id,
    required this.title,
    required this.content,
    required this.author,
    required this.timeText,
    required this.createdAt,
    this.isPinned = false,
    this.isDraft = false,
    this.iconBgColor = const Color(0xFF1E3A4B),
    this.iconCodePoint = 0xe12c, // Default campagin_rounded
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content,
      'author': author,
      'timeText': timeText,
      'createdAt': createdAt.toIso8601String(),
      'isPinned': isPinned,
      'isDraft': isDraft,
      'iconBgColor': iconBgColor.value,
      'iconCodePoint': iconCodePoint,
    };
  }

  factory Announcement.fromMap(Map<String, dynamic> map, String docId) {
    return Announcement(
      id: docId,
      title: map['title'] ?? '',
      content: map['content'] ?? '',
      author: map['author'] ?? 'Admin',
      timeText: map['timeText'] ?? '',
      createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt']) : DateTime.now(),
      isPinned: map['isPinned'] ?? false,
      isDraft: map['isDraft'] ?? false,
      iconBgColor: Color(map['iconBgColor'] ?? 0xFF1E3A4B),
      iconCodePoint: map['iconCodePoint'] ?? 0xe12c,
    );
  }
}

class AnnouncementProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Announcement> _announcements = [];

  List<Announcement> get announcements => _announcements;

  AnnouncementProvider() {
    _initRealTimeUpdates();
  }

  void _initRealTimeUpdates() {
    _firestore.collection('announcements')
      .orderBy('createdAt', descending: true)
      .snapshots()
      .listen((snapshot) {
        _announcements = snapshot.docs.map((doc) => Announcement.fromMap(doc.data(), doc.id)).toList();
        notifyListeners();
      });
  }

  Future<void> addAnnouncement(Announcement announcement) async {
    try {
      await _firestore.collection('announcements').add(announcement.toMap());
    } catch (e) {
      print("Error adding announcement: $e");
    }
  }

  Future<void> removeAnnouncement(String id) async {
    try {
      await _firestore.collection('announcements').doc(id).delete();
    } catch (e) {
      print("Error deleting announcement: $e");
    }
  }

  Future<void> togglePin(String id) async {
    try {
      final ann = _announcements.firstWhere((a) => a.id == id);
      await _firestore.collection('announcements').doc(id).update({
        'isPinned': !ann.isPinned,
      });
    } catch (e) {
      print("Error toggling pin: $e");
    }
  }

  Future<void> updateAnnouncement(String id, String title, String content, bool isPinned) async {
    try {
      await _firestore.collection('announcements').doc(id).update({
        'title': title,
        'content': content,
        'isPinned': isPinned,
      });
    } catch (e) {
      print("Error updating announcement: $e");
    }
  }
}
