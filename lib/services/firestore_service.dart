import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  static final FirestoreService _instance = FirestoreService._internal();
  factory FirestoreService() => _instance;
  FirestoreService._internal();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Generic Get Collection
  Stream<List<Map<String, dynamic>>> getCollectionStream(String path) {
    return _db.collection(path).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id; // Ensure ID is included
        return data;
      }).toList();
    });
  }

  // Generic Add Document
  Future<DocumentReference> addDocument(String path, Map<String, dynamic> data) {
    return _db.collection(path).add(data);
  }

  // Generic Set Document (Update or Create with specific ID)
  Future<void> setDocument(String path, String docId, Map<String, dynamic> data) {
    return _db.collection(path).doc(docId).set(data, SetOptions(merge: true));
  }

  // Generic Delete
  Future<void> deleteDocument(String path, String docId) {
    return _db.collection(path).doc(docId).delete();
  }
}
