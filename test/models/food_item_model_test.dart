import 'package:flutter_application_copcup/src/models/food_item_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FoodItemModel.fromJson', () {
    test('parses a full API payload', () {
      final item = FoodItemModel.fromJson({
        'id': 42,
        'quantity': 2,
        'name': 'Chicken Burger',
        'image': 'https://example.com/burger.png',
        'food_category_id': 4,
        'event_id': 9,
        'price': 7.5,
        'description': 'Grilled chicken, lettuce, mayo',
        'start_time': '2025-06-01T18:00:00.000Z',
        'end_time': '2025-06-01T23:00:00.000Z',
        'is_alcoholic': 0,
        'is_in_stock': 1,
      });

      expect(item.id, 42);
      expect(item.quantity, 2);
      expect(item.name, 'Chicken Burger');
      expect(item.foodCategoryId, 4);
      expect(item.eventId, 9);
      expect(item.price, 7.5);
      expect(item.startTime, DateTime.utc(2025, 6, 1, 18));
      expect(item.endTime, DateTime.utc(2025, 6, 1, 23));
      expect(item.isAlcoholic, 0);
      expect(item.isInStock, isTrue);
      expect(item.event, isNull);
    });

    test('still reads the legacy foodcategory_id key', () {
      final item = FoodItemModel.fromJson({'foodcategory_id': 6});

      expect(item.foodCategoryId, 6);
    });

    test('prefers food_category_id when both keys are present', () {
      final item = FoodItemModel.fromJson({
        'food_category_id': 8,
        'foodcategory_id': 6,
      });

      expect(item.foodCategoryId, 8);
    });

    test('keeps foodCategoryId through a toJson round trip', () {
      final first = FoodItemModel.fromJson({'food_category_id': 3});
      final second = FoodItemModel.fromJson(first.toJson());

      expect(second.foodCategoryId, 3);
    });

    test('converts integer prices to double', () {
      final item = FoodItemModel.fromJson({'price': 10});

      expect(item.price, 10.0);
      expect(item.price, isA<double>());
    });

    test('applies safe defaults for missing fields', () {
      final item = FoodItemModel.fromJson(<String, dynamic>{});

      expect(item.name, '');
      expect(item.description, '');
      expect(item.price, 0.0);
      expect(item.image, contains('No-Image-Placeholder'));
      expect(item.isAlcoholic, 0);
      expect(item.isInStock, isTrue);
    });

    test('marks item out of stock only when is_in_stock is 0', () {
      expect(FoodItemModel.fromJson({'is_in_stock': 0}).isInStock, isFalse);
      expect(FoodItemModel.fromJson({'is_in_stock': 1}).isInStock, isTrue);
    });

    test('ignores unparseable dates instead of throwing', () {
      final item = FoodItemModel.fromJson({'start_time': 'not-a-date'});

      expect(item.startTime, isNull);
    });
  });
}
