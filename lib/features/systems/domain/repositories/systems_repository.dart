import 'package:waseela_systems/features/systems/domain/entities/system_card.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_category.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_request.dart';
import 'dart:typed_data';

abstract class SystemsRepository {
  Stream<List<SystemCard>> watchSystems();
  Stream<List<SystemCategory>> watchCategories();
  Stream<List<SystemRequest>> watchRequests();
  Future<void> addSystem(SystemCard system);
  Future<String> uploadSystemImage({
    required Uint8List bytes,
    required String fileName,
  });
}
