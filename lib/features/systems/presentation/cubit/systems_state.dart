import 'package:equatable/equatable.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_card.dart';

class SystemsState extends Equatable {
  const SystemsState({
    this.items = const [],
    this.loading = false,
    this.submitting = false,
    this.uploadingImage = false,
    this.uploadedImageUrl,
    this.errorMessage,
    this.successMessage,
  });

  final List<SystemCard> items;
  final bool loading;
  final bool submitting;
  final bool uploadingImage;
  final String? uploadedImageUrl;
  final String? errorMessage;
  final String? successMessage;

  SystemsState copyWith({
    List<SystemCard>? items,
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
    loading,
    submitting,
    uploadingImage,
    uploadedImageUrl,
    errorMessage,
    successMessage,
  ];
}
