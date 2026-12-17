import 'package:flutter_application_copcup/src/models/event_category_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EventCategoryModel', () {
    test('parses a full API payload', () {
      final model = EventCategoryModel.fromJson({
        'id': 3,
        'image': 'https://example.com/music.png',
        'category_name': 'Music',
        'created_at': '2025-01-10T12:00:00.000Z',
        'updated_at': '2025-01-11T08:30:00.000Z',
      });

      expect(model.id, 3);
      expect(model.image, 'https://example.com/music.png');
      expect(model.categoryName, 'Music');
      expect(model.createdAt, DateTime.utc(2025, 1, 10, 12));
      expect(model.updatedAt, DateTime.utc(2025, 1, 11, 8, 30));
    });

    test('tolerates missing optional fields', () {
      final model = EventCategoryModel.fromJson({'id': 1});

      expect(model.id, 1);
      expect(model.categoryName, isNull);
      expect(model.createdAt, isNull);
      expect(model.updatedAt, isNull);
    });

    test('round-trips through toJson', () {
      final original = {
        'id': 7,
        'image': 'img.png',
        'category_name': 'Sports',
        'created_at': '2025-02-01T00:00:00.000Z',
        'updated_at': null,
      };

      expect(EventCategoryModel.fromJson(original).toJson(), original);
    });
  });
}
