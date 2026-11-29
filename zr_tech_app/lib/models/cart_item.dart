import 'product_model.dart';

class CartItem {
  final ProductModel product;
  final String shoppingType;
  int cartQuantity;

  final Map<String, String>? selectedVariant;

  CartItem({
    required this.product,
    required this.shoppingType,
    this.cartQuantity = 1,
    this.selectedVariant,
  });

  String get cartKey {
    if (selectedVariant == null || selectedVariant!.isEmpty) return product.id;
    final sortedKeys = selectedVariant!.keys.toList()..sort();
    final variantStr = sortedKeys.map((k) => '$k:${selectedVariant![k]}').join('|');
    return '${product.id}__$variantStr';
  }

  double get effectivePrice {
    if (selectedVariant != null && product.isVariable) {
      return product.getVariantPrice(selectedVariant!);
    }
    return product.price;
  }

  int get effectiveStock {
    if (selectedVariant != null && product.isVariable) {
      return product.getVariantQuantity(selectedVariant!);
    }
    return product.quantity;
  }

  double get lineTotal => effectivePrice * cartQuantity;

  String get variantLabel {
    if (selectedVariant == null || selectedVariant!.isEmpty) return '';
    return selectedVariant!.entries.map((e) => '${e.key}: ${e.value}').join(' | ');
  }
}
