import 'package:flutter_application_copcup/src/models/seller_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SellerModel', () {
    final json = {
      'name': 'Amina',
      'surname': 'Khan',
      'email': 'amina@example.com',
      'eventid': 12,
      'id': 5,
      'createdAt': '2025-03-01T10:00:00Z',
      'updatedAt': null,
    };

    test('parses required and optional fields', () {
      final seller = SellerModel.fromJson(json);

      expect(seller.name, 'Amina');
      expect(seller.surname, 'Khan');
      expect(seller.email, 'amina@example.com');
      expect(seller.eventid, 12);
      expect(seller.id, 5);
      expect(seller.createdAt, '2025-03-01T10:00:00Z');
      expect(seller.updatedAt, isNull);
    });

    test('round-trips through toJson', () {
      expect(SellerModel.fromJson(json).toJson(), json);
    });

    test('throws when a required field is missing', () {
      final incomplete = Map<String, dynamic>.from(json)..remove('email');

      expect(() => SellerModel.fromJson(incomplete), throwsA(isA<TypeError>()));
    });
  });
}
