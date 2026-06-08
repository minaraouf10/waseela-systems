import 'package:equatable/equatable.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_card.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_category.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_request.dart';

class SystemsState extends Equatable {
  const SystemsState({
    this.items = const [],
    this.categories = const [SystemCategory(id: 'all', name: 'All')],
    this.requests = const [],
    this.selectedCategoryId = 'all',
    this.loading = false,
    this.submitting = false,
    this.uploadingImage = false,
    this.uploadedImageUrl,
    this.errorMessage,
    this.successMessage,
  });

  final List<SystemCard> items;
  final List<SystemCategory> categories;
  final List<SystemRequest> requests;
  final String selectedCategoryId;
  final bool loading;
  final bool submitting;
  final bool uploadingImage;
  final String? uploadedImageUrl;
  final String? errorMessage;
  final String? successMessage;

  List<SystemCard> get filteredItems {
    if (selectedCategoryId == 'all') {
      return items;
    }
    return items.where((item) {
      final ids = item.categoryId.split(',').map((id) => id.trim());
      return ids.contains(selectedCategoryId);
    }).toList();
  }

  SystemsState copyWith({
    List<SystemCard>? items,
    List<SystemCategory>? categories,
    List<SystemRequest>? requests,
    String? selectedCategoryId,
    bool? loading,
    bool? submitting,
    bool? uploadingImage,
    String? uploadedImageUrl,
    String? errorMessage,
    String? successMessage,
    bool clearMessages = false,
    bool clearUploadedImage = false,
  }) {
    return SystemsState(
      items: items ?? this.items,
      categories: categories ?? this.categories,
      requests: requests ?? this.requests,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      loading: loading ?? this.loading,
      submitting: submitting ?? this.submitting,
      uploadingImage: uploadingImage ?? this.uploadingImage,
      uploadedImageUrl: clearUploadedImage
          ? null
          : uploadedImageUrl ?? this.uploadedImageUrl,
      errorMessage: clearMessages ? null : errorMessage ?? this.errorMessage,
      successMessage: clearMessages
          ? null
          : successMessage ?? this.successMessage,
    );
  }

  @override
  List<Object?> get props => [
        items,
        categories,
        requests,
        selectedCategoryId,
        loading,
        submitting,
        uploadingImage,
        uploadedImageUrl,
        errorMessage,
        successMessage,
      ];
}
