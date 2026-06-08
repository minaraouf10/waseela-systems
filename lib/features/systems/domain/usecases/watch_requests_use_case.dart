import 'package:waseela_systems/features/systems/domain/entities/system_request.dart';
import 'package:waseela_systems/features/systems/domain/repositories/systems_repository.dart';

class WatchRequestsUseCase {
  const WatchRequestsUseCase(this._repository);

  final SystemsRepository _repository;

  Stream<List<SystemRequest>> call() => _repository.watchRequests();
}
