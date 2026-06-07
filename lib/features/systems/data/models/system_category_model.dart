import 'package:waseela_systems/features/systems/domain/entities/system_category.dart';

class SystemCategoryModel extends SystemCategory {
  const SystemCategoryModel({required super.id, required super.name});

  factory SystemCategoryModel.fromMap(Map<String, dynamic> map) {
    return SystemCategoryModel(
      id: map['id']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }
}
