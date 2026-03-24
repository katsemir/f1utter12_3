import 'package:f1utter12_3/models/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Product', () {
    test('creates object from constructor', () {
      const product = Product(
        id: 1,
        title: 'Phone',
        price: 999.0,
        imageUrl: 'image.png',
        description: 'Nice phone',
      );

      expect(product.id, 1);
      expect(product.title, 'Phone');
      expect(product.price, 999.0);
      expect(product.imageUrl, 'image.png');
      expect(product.description, 'Nice phone');
    });

    test('fromJson parses correctly', () {
      final product = Product.fromJson({
        'id': 2,
        'title': 'Laptop',
        'price': 1500,
        'imageUrl': 'laptop.png',
        'description': 'Gaming',
      });

      expect(
        product,
        const Product(
          id: 2,
          title: 'Laptop',
          price: 1500,
          imageUrl: 'laptop.png',
          description: 'Gaming',
        ),
      );
    });

    test('toJson returns map', () {
      const product = Product(
        id: 3,
        title: 'Watch',
        price: 250,
        imageUrl: 'watch.png',
      );

      expect(product.toJson(), {
        'id': 3,
        'title': 'Watch',
        'price': 250.0,
        'imageUrl': 'watch.png',
        'description': '',
      });
    });

    test('copyWith updates selected fields', () {
      const product = Product(
        id: 1,
        title: 'Phone',
        price: 999.0,
        imageUrl: 'image.png',
      );

      final updated = product.copyWith(price: 799.0, title: 'Phone SE');

      expect(updated.price, 799.0);
      expect(updated.title, 'Phone SE');
      expect(updated.id, 1);
    });
  });
}
