import 'package:equatable/equatable.dart';

class SystemRequest extends Equatable {
  const SystemRequest({required this.id, required this.reqName});

  final String id;
  final String reqName;

  @override
  List<Object?> get props => [id, reqName];
}
