import '../models/product.dart';

/// Service fournissant les produits de l'application
class ProductService {
  /// Liste statique de produits factices
  static final List<Product> _products = [
    Product(
      id: '1',
      name: 'iPhone 15 Pro',
      price: 1199.99,
      imageUrl:
          'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=400&h=400&fit=crop',
    ),
    Product(
      id: '2',
      name: 'MacBook Air M2',
      price: 1299.99,
      imageUrl:
          'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=400&h=400&fit=crop',
    ),
    Product(
      id: '3',
      name: 'AirPods Pro',
      price: 249.99,
      imageUrl:
          'https://images.unsplash.com/photo-1606220945770-b5b6c2c55bf1?w=400&h=400&fit=crop',
    ),
    Product(
      id: '4',
      name: 'iPad Air',
      price: 599.99,
      imageUrl:
          'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=400&h=400&fit=crop',
    ),
    Product(
      id: '5',
      name: 'Apple Watch Series 9',
      price: 399.99,
      imageUrl:
          'https://images.unsplash.com/photo-1546868871-7041f2a55e12?w=400&h=400&fit=crop',
    ),
    Product(
      id: '6',
      name: 'HomePod mini',
      price: 99.99,
      imageUrl:
          'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=400&h=400&fit=crop',
    ),
    Product(
      id: '7',
      name: 'Magic Keyboard',
      price: 99.99,
      imageUrl:
          'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=400&h=400&fit=crop',
    ),
    Product(
      id: '8',
      name: 'Studio Display',
      price: 1599.99,
      imageUrl:
          'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=400&h=400&fit=crop',
    ),
  ];

  /// Récupère tous les produits
  static List<Product> getAllProducts() {
    return List.unmodifiable(_products);
  }

  /// Récupère un produit par son ID
  static Product? getProductById(String id) {
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }
}
