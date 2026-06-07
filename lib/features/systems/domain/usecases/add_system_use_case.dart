import 'package:waseela_systems/features/systems/domain/entities/system_card.dart';
import 'package:waseela_systems/features/systems/domain/repositories/systems_repository.dart';

class AddSystemUseCase {
  const AddSystemUseCase(this._repository);

  final SystemsRepository _repository;

  Future<void> call(SystemCard system) => _repository.addSystem(system);
}
