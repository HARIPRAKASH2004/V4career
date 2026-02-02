import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Service {
  final String id;
  final String title;
  final String category;
  final String stats;
  final String updated;
  String status; // Active, Draft, Archived
  final int iconCodePoint;
  final int colorValue;
  final String description;
  final String activeStudents;
  final String rating;
  bool showOnApp;
  bool allowSelfEnrolment;

  Service({
    required this.id,
    required this.title,
    required this.category,
    required this.stats,
    required this.updated,
    required this.status,
    required this.iconCodePoint,
    required this.colorValue,
    this.description = "",
    this.activeStudents = "0",
    this.rating = "0.0",
    this.showOnApp = true,
    this.allowSelfEnrolment = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'stats': stats,
      'updated': updated,
      'status': status,
      'iconCodePoint': iconCodePoint,
      'colorValue': colorValue,
      'description': description,
      'activeStudents': activeStudents,
      'rating': rating,
      'showOnApp': showOnApp,
      'allowSelfEnrolment': allowSelfEnrolment,
    };
  }

  factory Service.fromMap(Map<String, dynamic> map, String docId) {
    return Service(
      id: docId,
      title: map['title'] ?? '',
      category: map['category'] ?? '',
      stats: map['stats'] ?? '',
      updated: map['updated'] ?? '',
      status: map['status'] ?? 'Draft',
      iconCodePoint: map['iconCodePoint'] ?? Icons.business_center.codePoint,
      colorValue: map['colorValue'] ?? Colors.blue.value,
      description: map['description'] ?? '',
      activeStudents: map['activeStudents'] ?? '0',
      rating: map['rating'] ?? '0.0',
      showOnApp: map['showOnApp'] ?? true,
      allowSelfEnrolment: map['allowSelfEnrolment'] ?? false,
    );
  }

  Service copyWith({
    String? title,
    String? category,
    String? status,
    String? description,
    String? activeStudents,
    String? rating,
    bool? showOnApp,
    bool? allowSelfEnrolment,
  }) {
    return Service(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      stats: stats,
      updated: updated,
      status: status ?? this.status,
      iconCodePoint: iconCodePoint,
      colorValue: colorValue,
      description: description ?? this.description,
      activeStudents: activeStudents ?? this.activeStudents,
      rating: rating ?? this.rating,
      showOnApp: showOnApp ?? this.showOnApp,
      allowSelfEnrolment: allowSelfEnrolment ?? this.allowSelfEnrolment,
    );
  }
}

class ServiceProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Service> _services = [];

  List<Service> get services => _services;

  ServiceProvider() {
    _initRealTimeUpdates();
  }

  void _initRealTimeUpdates() {
    _firestore.collection('services').snapshots().listen((snapshot) {
      _services = snapshot.docs.map((doc) => Service.fromMap(doc.data(), doc.id)).toList();
      notifyListeners();
    });
  }

  Future<void> updateService(Service updatedService) async {
    try {
      await _firestore.collection('services').doc(updatedService.id).update(updatedService.toMap());
    } catch (e) {
      print("Error updating service: $e");
    }
  }

  Future<void> archiveService(String id) async {
    try {
      await _firestore.collection('services').doc(id).update({'status': 'Archived'});
    } catch (e) {
      print("Error archiving service: $e");
    }
  }

  Future<void> addService(Service service) async {
    try {
      await _firestore.collection('services').add(service.toMap());
    } catch (e) {
      print("Error adding service: $e");
    }
  }
}
