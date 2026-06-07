import 'package:waseela_systems/features/systems/domain/entities/system_category.dart';
import 'package:waseela_systems/features/systems/domain/repositories/systems_repository.dart';

class WatchCategoriesUseCase {
  const WatchCategoriesUseCase(this._repository);

  final SystemsRepository _repository;

  Stream<List<SystemCategory>> call() => _repository.watchCategories();
}
