import 'dart:typed_data';

import 'package:waseela_systems/features/systems/data/datasources/systems_remote_data_source.dart';
import 'package:waseela_systems/features/systems/data/models/system_card_model.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_card.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_category.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_request.dart';
import 'package:waseela_systems/features/systems/domain/repositories/systems_repository.dart';

class SystemsRepositoryImpl implements SystemsRepository {
  const SystemsRepositoryImpl({required this.remoteDataSource});

  final SystemsRemoteDataSource remoteDataSource;

  @override
  Future<void> addSystem(SystemCard system) {
    return remoteDataSource.addSystem(
      SystemCardModel(
        id: system.id,
        name: system.name,
        description: system.description,
        url: system.url,
        imageUrl: system.imageUrl,
        categoryId: system.categoryId,
      ),
    );
  }

  @override
  Stream<List<SystemCard>> watchSystems() => remoteDataSource.watchSystems();

  @override
  Stream<List<SystemCategory>> watchCategories() =>
      remoteDataSource.watchCategories();

  @override
  Stream<List<SystemRequest>> watchRequests() =>
      remoteDataSource.watchRequests();

  @override
  Future<String> uploadSystemImage({
    required Uint8List bytes,
    required String fileName,
  }) {
    return remoteDataSource.uploadSystemImage(bytes: bytes, fileName: fileName);
  }
}
