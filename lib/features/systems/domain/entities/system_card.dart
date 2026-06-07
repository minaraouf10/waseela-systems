import 'package:equatable/equatable.dart';

class SystemCard extends Equatable {
  const SystemCard({
    required this.id,
    required this.name,
    required this.description,
    required this.url,
    required this.imageUrl,
  });

  final String id;
  final String name;
  final String description;
  final String url;
  final String imageUrl;

  @override
  List<Object?> get props => [id, name, description, url, imageUrl];
}
