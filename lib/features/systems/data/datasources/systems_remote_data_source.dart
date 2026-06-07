import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:waseela_systems/features/systems/data/models/system_card_model.dart';

abstract class SystemsRemoteDataSource {
  Stream<List<SystemCardModel>> watchSystems();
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
