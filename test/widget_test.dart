import 'package:flutter_test/flutter_test.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_card.dart';

void main() {
  test('SystemCard keeps expected values', () {
    const card = SystemCard(
      id: '1',
      name: 'Finance',
      description: 'Manage finance',
      url: 'https://example.com',
      imageUrl: 'https://example.com/image.png',
    );

    expect(card.name, 'Finance');
    expect(card.url.startsWith('https://'), isTrue);
  });
}
