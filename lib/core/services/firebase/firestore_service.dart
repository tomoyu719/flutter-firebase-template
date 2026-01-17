import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore;

  FirestoreService(this._firestore);

  /// Get a collection reference
  CollectionReference<Map<String, dynamic>> collection(String path) {
    return _firestore.collection(path);
  }

  /// Get a document reference
  DocumentReference<Map<String, dynamic>> document(String path) {
    return _firestore.doc(path);
  }

  /// Get a single document
  Future<DocumentSnapshot<Map<String, dynamic>>> getDocument(String path) {
    return _firestore.doc(path).get();
  }

  /// Get documents from a collection
  Future<QuerySnapshot<Map<String, dynamic>>> getCollection(String path) {
    return _firestore.collection(path).get();
  }

  /// Stream a document
  Stream<DocumentSnapshot<Map<String, dynamic>>> streamDocument(String path) {
    return _firestore.doc(path).snapshots();
  }

  /// Stream a collection
  Stream<QuerySnapshot<Map<String, dynamic>>> streamCollection(String path) {
    return _firestore.collection(path).snapshots();
  }

  /// Add a document to a collection (auto-generated ID)
  Future<DocumentReference<Map<String, dynamic>>> addDocument(
    String collectionPath,
    Map<String, dynamic> data,
  ) {
    return _firestore.collection(collectionPath).add(data);
  }

  /// Set a document (create or overwrite)
  Future<void> setDocument(
    String path,
    Map<String, dynamic> data, {
    bool merge = false,
  }) {
    return _firestore.doc(path).set(data, SetOptions(merge: merge));
  }

  /// Update a document
  Future<void> updateDocument(String path, Map<String, dynamic> data) {
    return _firestore.doc(path).update(data);
  }

  /// Delete a document
  Future<void> deleteDocument(String path) {
    return _firestore.doc(path).delete();
  }

  /// Run a transaction
  Future<T> runTransaction<T>(
    Future<T> Function(Transaction transaction) handler,
  ) {
    return _firestore.runTransaction(handler);
  }

  /// Get a batch writer
  WriteBatch batch() {
    return _firestore.batch();
  }

  /// Server timestamp
  static FieldValue get serverTimestamp => FieldValue.serverTimestamp();

  /// Delete field
  static FieldValue get deleteField => FieldValue.delete();

  /// Array union
  static FieldValue arrayUnion(List<dynamic> elements) =>
      FieldValue.arrayUnion(elements);

  /// Array remove
  static FieldValue arrayRemove(List<dynamic> elements) =>
      FieldValue.arrayRemove(elements);

  /// Increment
  static FieldValue increment(num value) => FieldValue.increment(value);
}
