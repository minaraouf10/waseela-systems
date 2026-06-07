import 'dart:typed_data';

import 'package:waseela_systems/features/systems/domain/repositories/systems_repository.dart';

class UploadSystemImageUseCase {
  const UploadSystemImageUseCase(this._repository);

  final SystemsRepository _repository;

  Future<String> call({required Uint8List bytes, required String fileName}) {
    return _repository.uploadSystemImage(bytes: bytes, fileName: fileName);
  }
}
