import 'package:f1utter12_3/models/product.dart';
import 'package:f1utter12_3/services/cart_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CartService', () {
    late CartService cartService;

    const product1 = Product(
      id: 1,
      title: 'Phone',
      price: 500.0,
      imageUrl: 'phone.png',
    );

    const product2 = Product(
      id: 2,
      title: 'Laptop',
      price: 1200.0,
      imageUrl: 'laptop.png',
    );

    setUp(() {
      cartService = CartService();
    });

    test('adds product to cart', () {
      cartService.addToCart(product1);

      expect(cartService.items.length, 1);
      expect(cartService.items.first.quantity, 1);
    });

    test('increases quantity for duplicate product', () {
      cartService.addToCart(product1);
      cartService.addToCart(product1);

      expect(cartService.items.length, 1);
      expect(cartService.items.first.quantity, 2);
    });

    test('adds different products separately', () {
      cartService.addToCart(product1);
      cartService.addToCart(product2);

      expect(cartService.items.length, 2);
    });

    test('decreases quantity by one', () {
      cartService.addToCart(product1);
      cartService.addToCart(product1);
      cartService.decreaseQuantity(product1.id);

      expect(cartService.items.first.quantity, 1);
    });

    test('removes item when quantity becomes zero', () {
      cartService.addToCart(product1);
      cartService.decreaseQuantity(product1.id);

      expect(cartService.items, isEmpty);
    });

    test('removeFromCart deletes item', () {
      cartService.addToCart(product1);
      cartService.removeFromCart(product1.id);

      expect(cartService.items, isEmpty);
    });

    test('clearCart removes all items', () {
      cartService.addToCart(product1);
      cartService.addToCart(product2);
      cartService.clearCart();

      expect(cartService.items, isEmpty);
    });

    test('calculates total price correctly', () {
      cartService.addToCart(product1);
      cartService.addToCart(product1);
      cartService.addToCart(product2);

      expect(cartService.totalPrice, 2200.0);
    });

    test('calculates item count correctly', () {
      cartService.addToCart(product1);
      cartService.addToCart(product1);
      cartService.addToCart(product2);

      expect(cartService.itemCount, 3);
    });
  });
}
