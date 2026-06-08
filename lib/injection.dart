import 'package:get_it/get_it.dart';
import 'package:waseela_systems/features/systems/data/datasources/systems_remote_data_source.dart';
import 'package:waseela_systems/features/systems/data/repositories/systems_repository_impl.dart';
import 'package:waseela_systems/features/systems/domain/repositories/systems_repository.dart';
import 'package:waseela_systems/features/systems/domain/usecases/add_system_use_case.dart';
import 'package:waseela_systems/features/systems/domain/usecases/upload_system_image_use_case.dart';
import 'package:waseela_systems/features/systems/domain/usecases/watch_systems_use_case.dart';
import 'package:waseela_systems/features/systems/domain/usecases/watch_categories_use_case.dart';
import 'package:waseela_systems/features/systems/domain/usecases/watch_requests_use_case.dart';
import 'package:waseela_systems/features/systems/presentation/cubit/systems_cubit.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  getIt
    ..registerLazySingleton<SystemsRemoteDataSource>(
      FirestoreSystemsRemoteDataSource.new,
    )
    ..registerLazySingleton<SystemsRepository>(
      () => SystemsRepositoryImpl(remoteDataSource: getIt()),
    )
    ..registerLazySingleton(() => WatchSystemsUseCase(getIt()))
    ..registerLazySingleton(() => WatchCategoriesUseCase(getIt()))
    ..registerLazySingleton(() => WatchRequestsUseCase(getIt()))
    ..registerLazySingleton(() => AddSystemUseCase(getIt()))
    ..registerLazySingleton(() => UploadSystemImageUseCase(getIt()))
    ..registerFactory(() => SystemsCubit(getIt(), getIt(), getIt(), getIt(), getIt()));
}
