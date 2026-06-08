import 'dart:typed_data';
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_card.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_category.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_request.dart';
import 'package:waseela_systems/features/systems/domain/usecases/add_system_use_case.dart';
import 'package:waseela_systems/features/systems/domain/usecases/upload_system_image_use_case.dart';
import 'package:waseela_systems/features/systems/domain/usecases/watch_systems_use_case.dart';
import 'package:waseela_systems/features/systems/domain/usecases/watch_categories_use_case.dart';
import 'package:waseela_systems/features/systems/domain/usecases/watch_requests_use_case.dart';
import 'package:waseela_systems/features/systems/presentation/cubit/systems_state.dart';

class SystemsCubit extends Cubit<SystemsState> {
  SystemsCubit(
    this._watchSystems,
    this._watchCategories,
    this._watchRequests,
    this._addSystem,
    this._uploadSystemImage,
  ) : super(const SystemsState());

  final WatchSystemsUseCase _watchSystems;
  final WatchCategoriesUseCase _watchCategories;
  final WatchRequestsUseCase _watchRequests;
  final AddSystemUseCase _addSystem;
  final UploadSystemImageUseCase _uploadSystemImage;
  
  StreamSubscription<List<SystemCard>>? _systemsSubscription;
  StreamSubscription<List<SystemCategory>>? _categoriesSubscription;
  StreamSubscription<List<SystemRequest>>? _requestsSubscription;

  Future<void> loadSystems() async {
    emit(state.copyWith(loading: true, clearMessages: true));
    await _systemsSubscription?.cancel();
    await _categoriesSubscription?.cancel();
    await _requestsSubscription?.cancel();

    _systemsSubscription = _watchSystems().listen(
      (items) => emit(state.copyWith(items: items, loading: false)),
      onError: (_) => emit(
        state.copyWith(
          loading: false,
          errorMessage: 'Could not load systems. Check Firebase rules/config.',
        ),
      ),
    );

    _categoriesSubscription = _watchCategories().listen(
      (categories) {
        final fullCategories = [
          const SystemCategory(id: 'all', name: 'All'),
          ...categories,
        ];
        emit(state.copyWith(categories: fullCategories));
      },
      onError: (_) {
        emit(
          state.copyWith(
            errorMessage: 'Could not load categories.',
          ),
        );
      },
    );

    _requestsSubscription = _watchRequests().listen(
      (requests) => emit(state.copyWith(requests: requests)),
      onError: (_) {
        emit(
          state.copyWith(
            errorMessage: 'Could not load requests.',
          ),
        );
      },
    );
  }

  void selectCategory(String categoryId) {
    emit(state.copyWith(selectedCategoryId: categoryId));
  }

  Future<void> addNewSystem({
    required String name,
    required String description,
    required String url,
    required String imageUrl,
    required String categoryId,
  }) async {
    emit(state.copyWith(submitting: true, clearMessages: true));
    try {
      await _addSystem(
        SystemCard(
          id: '',
          name: name.trim(),
          description: description.trim(),
          url: url.trim(),
          imageUrl: imageUrl.trim(),
          categoryId: categoryId.trim(),
        ),
      );
      emit(
        state.copyWith(
          submitting: false,
          clearUploadedImage: true,
          successMessage: 'System added successfully.',
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          submitting: false,
          errorMessage: 'Could not add system.',
        ),
      );
    }
  }

  Future<void> uploadImageFromDevice({
    required Uint8List bytes,
    required String fileName,
  }) async {
    emit(state.copyWith(uploadingImage: true, clearMessages: true));
    try {
      final downloadUrl = await _uploadSystemImage(
        bytes: bytes,
        fileName: fileName,
      );
      emit(
        state.copyWith(
          uploadingImage: false,
          uploadedImageUrl: downloadUrl,
          successMessage: 'Image uploaded successfully.',
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          uploadingImage: false,
          errorMessage: 'Image upload failed.',
        ),
      );
    }
  }

  void clearMessages() => emit(state.copyWith(clearMessages: true));

  @override
  Future<void> close() async {
    await _systemsSubscription?.cancel();
    await _categoriesSubscription?.cancel();
    await _requestsSubscription?.cancel();
    return super.close();
  }
}
