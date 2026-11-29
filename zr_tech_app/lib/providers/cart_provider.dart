import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import '../models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalItems =>
      _items.fold<int>(0, (sum, item) => sum + item.cartQuantity);

  double get totalPrice =>
      _items.fold<double>(0, (sum, item) => sum + item.lineTotal);

  bool isInCart(String productId, {Map<String, String>? variant}) {
    final key = _buildCartKey(productId, variant);
    return _items.any((item) => item.cartKey == key);
  }

  CartItem? getCartItem(String productId, {Map<String, String>? variant}) {
    final key = _buildCartKey(productId, variant);
    try {
      return _items.firstWhere((item) => item.cartKey == key);
    } catch (_) {
      return null;
    }
  }

  String _buildCartKey(String productId, Map<String, String>? variant) {
    if (variant == null || variant.isEmpty) return productId;
    final sortedKeys = variant.keys.toList()..sort();
    final variantStr = sortedKeys.map((k) => '$k:${variant[k]}').join('|');
    return '${productId}__$variantStr';
  }

  bool addToCart(ProductModel product, {
    required String shoppingType,
    Map<String, String>? selectedVariant,
  }) {
    final existing = getCartItem(product.id, variant: selectedVariant);

    final stockLimit = (selectedVariant != null && product.isVariable)
        ? product.getVariantQuantity(selectedVariant)
        : product.quantity;

    if (existing != null) {

      if (existing.cartQuantity >= stockLimit) {
        return false;
      }
      existing.cartQuantity++;
    } else {

      final startQty = shoppingType == 'gros' ? product.minQuantity : 1;
      if (stockLimit < startQty) return false;
      _items.add(CartItem(
        product: product,
        shoppingType: shoppingType,
        cartQuantity: startQty,
        selectedVariant: selectedVariant,
      ));
    }

    notifyListeners();
    return true;
  }

  void removeFromCart(String productId, {Map<String, String>? variant}) {
    final key = _buildCartKey(productId, variant);
    _items.removeWhere((item) => item.cartKey == key);
    notifyListeners();
  }

  bool increaseQuantity(String productId, {Map<String, String>? variant}) {
    final item = getCartItem(productId, variant: variant);
    if (item == null) return false;

    if (item.cartQuantity >= item.effectiveStock) {
      return false;
    }

    item.cartQuantity++;
    notifyListeners();
    return true;
  }

  void decreaseQuantity(String productId, {Map<String, String>? variant}) {
    final item = getCartItem(productId, variant: variant);
    if (item == null) return;

    final minQty = item.shoppingType == 'gros' ? item.product.minQuantity : 1;
    if (item.cartQuantity <= minQty) {
      removeFromCart(productId, variant: variant);
    } else {
      item.cartQuantity--;
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
