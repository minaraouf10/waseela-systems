import 'package:waseela_systems/features/systems/domain/entities/system_card.dart';
import 'dart:typed_data';

abstract class SystemsRepository {
  Stream<List<SystemCard>> watchSystems();
  Future<void> addSystem(SystemCard system);
  Future<String> uploadSystemImage({
    required Uint8List bytes,
    required String fileName,
  });
}
