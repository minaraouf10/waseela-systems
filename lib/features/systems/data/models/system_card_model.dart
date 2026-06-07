import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_card.dart';

class SystemCardModel extends SystemCard {
  const SystemCardModel({
    required super.id,
    required super.name,
    required super.description,
    required super.url,
    required super.imageUrl,
  });

  factory SystemCardModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? <String, dynamic>{};
    String readString(List<String> keys) {
      for (final key in keys) {
        final value = data[key];
        if (value is String && value.trim().isNotEmpty) {
          return value.trim();
        }
      }
      return '';
    }

    return SystemCardModel(
      id: doc.id,
      name: readString(['name', 'systemName', 'title']),
      description: readString(['description', 'desc']),
      url: readString(['url', 'link', 'systemUrl']),
      imageUrl: readString([
        'imageUrl',
        'imageURL',
        'image',
        'imgUrl',
        'thumbnail',
      ]),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'url': url,
      'imageUrl': imageUrl,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
