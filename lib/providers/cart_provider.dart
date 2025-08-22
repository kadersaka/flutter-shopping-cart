import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

/// Provider gérant l'état du panier d'achat
class CartProvider with ChangeNotifier {
  /// Liste des éléments dans le panier
  final Map<String, CartItem> _items = {};

  /// Getter pour récupérer tous les éléments du panier
  Map<String, CartItem> get items => {..._items};

  /// Getter pour récupérer la liste des éléments du panier
  List<CartItem> get cartItems => _items.values.toList();

  /// Getter pour récupérer le nombre total d'éléments dans le panier
  int get itemCount => _items.length;

  /// Getter pour récupérer le nombre total de produits (avec quantités)
  int get totalQuantity {
    return _items.values.fold(0, (sum, item) => sum + item.quantity);
  }

  /// Getter pour récupérer le prix total du panier
  double get totalAmount {
    return _items.values.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  /// Ajoute un produit au panier
  void addItem(Product product) {
    if (_items.containsKey(product.id)) {
      // Si le produit existe déjà, on augmente la quantité
      _items.update(
        product.id,
        (existingItem) => existingItem.copyWith(
          quantity: existingItem.quantity + 1,
        ),
      );
    } else {
      // Sinon, on ajoute un nouvel élément
      _items.putIfAbsent(
        product.id,
        () => CartItem(product: product, quantity: 1),
      );
    }
    notifyListeners();
  }

  /// Supprime un produit du panier
  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  /// Diminue la quantité d'un produit
  void decreaseQuantity(String productId) {
    if (!_items.containsKey(productId)) return;
    
    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existingItem) => existingItem.copyWith(
          quantity: existingItem.quantity - 1,
        ),
      );
    } else {
      // Si la quantité devient 0, on supprime l'élément
      _items.remove(productId);
    }
    notifyListeners();
  }

  /// Vide complètement le panier
  void clear() {
    _items.clear();
    notifyListeners();
  }

  /// Vérifie si un produit est dans le panier
  bool isInCart(String productId) {
    return _items.containsKey(productId);
  }

  /// Récupère la quantité d'un produit dans le panier
  int getQuantity(String productId) {
    return _items[productId]?.quantity ?? 0;
  }
}
