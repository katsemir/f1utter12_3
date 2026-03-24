import 'package:f1utter12_3/models/cart_item.dart';
import 'package:f1utter12_3/models/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CartItem', () {
    const product = Product(
      id: 1,
      title: 'Phone',
      price: 500.0,
      imageUrl: 'phone.png',
    );

    test('calculates subtotal correctly', () {
      const item = CartItem(product: product, quantity: 3);
      expect(item.subtotal, 1500.0);
    });

    test('copyWith changes quantity', () {
      const item = CartItem(product: product, quantity: 1);
      final updated = item.copyWith(quantity: 4);

      expect(updated.quantity, 4);
      expect(updated.product, product);
    });

    test('serializes and deserializes correctly', () {
      const item = CartItem(product: product, quantity: 2);
      final json = item.toJson();
      final restored = CartItem.fromJson(json);

      expect(restored, item);
    });
  });
}
