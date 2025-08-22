import 'package:flutter_test/flutter_test.dart';
import 'package:shopping_cart/models/product.dart';
import 'package:shopping_cart/models/cart_item.dart';

void main() {
  group('Product Model Tests', () {
    test('should create a product with correct properties', () {
      // Arrange
      const product = Product(
        id: '1',
        name: 'Test Product',
        price: 99.99,
        imageUrl: 'https://example.com/image.jpg',
      );

      // Assert
      expect(product.id, '1');
      expect(product.name, 'Test Product');
      expect(product.price, 99.99);
      expect(product.imageUrl, 'https://example.com/image.jpg');
    });

    test('should create product from map', () {
      // Arrange
      final map = {
        'id': '2',
        'name': 'Test Product 2',
        'price': 149.99,
        'imageUrl': 'https://example.com/image2.jpg',
      };

      // Act
      final product = Product.fromMap(map);

      // Assert
      expect(product.id, '2');
      expect(product.name, 'Test Product 2');
      expect(product.price, 149.99);
      expect(product.imageUrl, 'https://example.com/image2.jpg');
    });

    test('should convert product to map', () {
      // Arrange
      const product = Product(
        id: '3',
        name: 'Test Product 3',
        price: 199.99,
        imageUrl: 'https://example.com/image3.jpg',
      );

      // Act
      final map = product.toMap();

      // Assert
      expect(map['id'], '3');
      expect(map['name'], 'Test Product 3');
      expect(map['price'], 199.99);
      expect(map['imageUrl'], 'https://example.com/image3.jpg');
    });

    test('should copy product with modifications', () {
      // Arrange
      const originalProduct = Product(
        id: '4',
        name: 'Original Product',
        price: 299.99,
        imageUrl: 'https://example.com/original.jpg',
      );

      // Act
      final modifiedProduct = originalProduct.copyWith(
        name: 'Modified Product',
        price: 399.99,
      );

      // Assert
      expect(modifiedProduct.id, '4');
      expect(modifiedProduct.name, 'Modified Product');
      expect(modifiedProduct.price, 399.99);
      expect(modifiedProduct.imageUrl, 'https://example.com/original.jpg');
    });

    test('should handle equality correctly', () {
      // Arrange
      const product1 = Product(
        id: '5',
        name: 'Product 1',
        price: 99.99,
        imageUrl: 'https://example.com/1.jpg',
      );
      const product2 = Product(
        id: '5',
        name: 'Product 2',
        price: 199.99,
        imageUrl: 'https://example.com/2.jpg',
      );
      const product3 = Product(
        id: '6',
        name: 'Product 1',
        price: 99.99,
        imageUrl: 'https://example.com/1.jpg',
      );

      // Assert
      expect(product1, equals(product2)); // Same ID
      expect(product1, isNot(equals(product3))); // Different ID
    });
  });

  group('CartItem Model Tests', () {
    late Product testProduct;

    setUp(() {
      testProduct = const Product(
        id: '1',
        name: 'Test Product',
        price: 99.99,
        imageUrl: 'https://example.com/image.jpg',
      );
    });

    test('should create cart item with correct properties', () {
      // Arrange
      final cartItem = CartItem(
        product: testProduct,
        quantity: 2,
      );

      // Assert
      expect(cartItem.product, testProduct);
      expect(cartItem.quantity, 2);
    });

    test('should calculate total price correctly', () {
      // Arrange
      final cartItem = CartItem(
        product: testProduct,
        quantity: 3,
      );

      // Act
      final totalPrice = cartItem.totalPrice;

      // Assert
      expect(totalPrice, 99.99 * 3);
    });

    test('should copy cart item with modifications', () {
      // Arrange
      final originalCartItem = CartItem(
        product: testProduct,
        quantity: 1,
      );

      // Act
      final modifiedCartItem = originalCartItem.copyWith(quantity: 5);

      // Assert
      expect(modifiedCartItem.product, testProduct);
      expect(modifiedCartItem.quantity, 5);
    });

    test('should handle equality correctly', () {
      // Arrange
      final cartItem1 = CartItem(
        product: testProduct,
        quantity: 1,
      );
      final cartItem2 = CartItem(
        product: testProduct,
        quantity: 2,
      );
      final cartItem3 = CartItem(
        product: Product(
          id: '2',
          name: 'Different Product',
          price: 199.99,
          imageUrl: 'https://example.com/different.jpg',
        ),
        quantity: 1,
      );

      // Assert
      expect(cartItem1, equals(cartItem2)); // Same product ID
      expect(cartItem1, isNot(equals(cartItem3))); // Different product ID
    });
  });
}
