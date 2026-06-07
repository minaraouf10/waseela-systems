import 'package:waseela_systems/features/systems/domain/entities/system_card.dart';
import 'package:waseela_systems/features/systems/domain/repositories/systems_repository.dart';

class WatchSystemsUseCase {
  const WatchSystemsUseCase(this._repository);

  final SystemsRepository _repository;

  Stream<List<SystemCard>> call() => _repository.watchSystems();
}
