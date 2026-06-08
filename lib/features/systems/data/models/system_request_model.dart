import 'package:waseela_systems/features/systems/domain/entities/system_request.dart';

class SystemRequestModel extends SystemRequest {
  const SystemRequestModel({required super.id, required super.reqName});

  factory SystemRequestModel.fromMap(Map<String, dynamic> map) {
    return SystemRequestModel(
      id: map['id']?.toString() ?? '',
      reqName: map['req_name']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'req_name': reqName,
    };
  }
}
