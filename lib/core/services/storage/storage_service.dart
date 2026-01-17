import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage;

  StorageService(this._storage);

  /// Get a reference to a file
  Reference ref(String path) {
    return _storage.ref(path);
  }

  /// Upload a file from bytes
  Future<String> uploadBytes(
    String path,
    Uint8List data, {
    SettableMetadata? metadata,
  }) async {
    final ref = _storage.ref(path);
    await ref.putData(data, metadata);
    return await ref.getDownloadURL();
  }

  /// Upload a file from a string (base64, data url, etc.)
  Future<String> uploadString(
    String path,
    String data, {
    PutStringFormat format = PutStringFormat.raw,
    SettableMetadata? metadata,
  }) async {
    final ref = _storage.ref(path);
    await ref.putString(data, format: format, metadata: metadata);
    return await ref.getDownloadURL();
  }

  /// Get download URL for a file
  Future<String> getDownloadURL(String path) {
    return _storage.ref(path).getDownloadURL();
  }

  /// Delete a file
  Future<void> delete(String path) {
    return _storage.ref(path).delete();
  }

  /// Get metadata for a file
  Future<FullMetadata> getMetadata(String path) {
    return _storage.ref(path).getMetadata();
  }

  /// Update metadata for a file
  Future<FullMetadata> updateMetadata(
    String path,
    SettableMetadata metadata,
  ) {
    return _storage.ref(path).updateMetadata(metadata);
  }

  /// List all files in a directory
  Future<ListResult> listAll(String path) {
    return _storage.ref(path).listAll();
  }

  /// List files with pagination
  Future<ListResult> list(String path, {int? maxResults, String? pageToken}) {
    return _storage.ref(path).list(ListOptions(
          maxResults: maxResults,
          pageToken: pageToken,
        ));
  }
}
