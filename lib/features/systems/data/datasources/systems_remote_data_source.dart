import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:waseela_systems/features/systems/data/models/system_card_model.dart';
import 'package:waseela_systems/features/systems/data/models/system_category_model.dart';
import 'package:waseela_systems/features/systems/data/models/system_request_model.dart';

abstract class SystemsRemoteDataSource {
  Stream<List<SystemCardModel>> watchSystems();
  Stream<List<SystemCategoryModel>> watchCategories();
  Stream<List<SystemRequestModel>> watchRequests();
  Future<void> addSystem(SystemCardModel system);
  Future<String> uploadSystemImage({
    required Uint8List bytes,
    required String fileName,
  });
}

class FirestoreSystemsRemoteDataSource implements SystemsRemoteDataSource {
  FirestoreSystemsRemoteDataSource();

  final _collection = FirebaseFirestore.instance.collection('systems');
  final _storage = FirebaseStorage.instance;

  @override
  Stream<List<SystemCardModel>> watchSystems() {
    return _collection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map(SystemCardModel.fromFirestore).toList(),
        );
  }

  @override
  Stream<List<SystemCategoryModel>> watchCategories() {
    return FirebaseFirestore.instance
        .collection('utils')
        .doc('constants')
        .snapshots()
        .map((snapshot) {
          if (!snapshot.exists) return [];
          final data = snapshot.data();
          if (data == null) return [];
          final categoriesList = data['categories'];
          if (categoriesList is List) {
            return categoriesList
                .map((item) {
                  if (item is Map) {
                    return SystemCategoryModel.fromMap(
                      Map<String, dynamic>.from(item),
                    );
                  }
                  return null;
                })
                .whereType<SystemCategoryModel>()
                .toList();
          }
          return [];
        });
  }

  @override
  Stream<List<SystemRequestModel>> watchRequests() {
    return FirebaseFirestore.instance
        .collection('utils')
        .doc('constants')
        .snapshots()
        .map((snapshot) {
          if (!snapshot.exists) return [];
          final data = snapshot.data();
          if (data == null) return [];
          final requestsList = data['requests'];
          if (requestsList is List) {
            return requestsList
                .map((item) {
                  if (item is Map) {
                    return SystemRequestModel.fromMap(
                      Map<String, dynamic>.from(item),
                    );
                  }
                  return null;
                })
                .whereType<SystemRequestModel>()
                .toList();
          }
          return [];
        });
  }

  @override
  Future<void> addSystem(SystemCardModel system) async {
    await _collection.add(system.toFirestore());
  }

  @override
  Future<String> uploadSystemImage({
    required Uint8List bytes,
    required String fileName,
  }) async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final ref = _storage.ref().child('systems/$timestamp-$fileName');
    await ref.putData(bytes, SettableMetadata(contentType: 'image/png'));
    return ref.getDownloadURL();
  }
}
