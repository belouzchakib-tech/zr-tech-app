import 'package:firebase_database/firebase_database.dart';
import '../models/order_model.dart';
import '../services/product_service.dart';
import '../services/auth_service.dart';

class OrderService {
  final DatabaseReference _dbRef =
      FirebaseDatabase.instance.ref().child('orders');

  Future<void> placeOrder(OrderModel order) async {

    final orderId = _dbRef.push().key ?? DateTime.now().millisecondsSinceEpoch.toString();

    final orderData = order.toMap();
    orderData['createdAt'] = DateTime.now().millisecondsSinceEpoch;

    // The database rules only let stock go down together with a new order for
    // that product, so both are written in one atomic update. Retried because
    // another customer may buy the same product in between.
    final product =
        'products/${order.shoppingType}/${order.categoryId}/${order.subcategoryId}/${order.productId}';
    for (var attempt = 0; attempt < 3; attempt++) {
      try {
        final snapshot = await _dbRef.root.child('$product/quantity').get();
        final stock = (snapshot.value as num?)?.toInt() ?? 0;
        if (stock <= 0) break;
        await _dbRef.root.update({
          'orders/$orderId': orderData,
          '$product/quantity': (stock - order.quantity).clamp(0, stock),
          '$product/lastOrder': orderId,
        });
        return;
      } catch (_) {}
    }

    // Never lose an order because of the stock.
    await _dbRef.child(orderId).set(orderData);

    try {
      final productService = ProductService();
      await productService.decreaseQuantity(
        shoppingType: order.shoppingType,
        categoryId: order.categoryId,
        subcategoryId: order.subcategoryId,
        productId: order.productId,
        amount: order.quantity,
      );
    } catch (_) {

    }
  }

  Future<List<OrderModel>> getAllOrders() async {
    await AuthService().requireAdmin();
    final snapshot = await _dbRef.get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final data = Map<String, dynamic>.from(snapshot.value as Map);
    final orders = <OrderModel>[];

    data.forEach((key, value) {
      if (value is Map) {
        orders.add(
          OrderModel.fromMap(key, Map<String, dynamic>.from(value)),
        );
      }
    });

    orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return orders;
  }

  Future<List<OrderModel>> getOrdersByUserId(String userId) async {
    if (userId.isEmpty) return [];

    final snapshot = await _dbRef.orderByChild('userId').equalTo(userId).get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final data = Map<String, dynamic>.from(snapshot.value as Map);
    final orders = <OrderModel>[];

    data.forEach((key, value) {
      if (value is Map) {
        orders.add(
          OrderModel.fromMap(key, Map<String, dynamic>.from(value)),
        );
      }
    });

    orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return orders;
  }

  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    await AuthService().requireAdmin();
    await _dbRef.child(orderId).update({'status': newStatus});
  }

  Future<void> deleteOrder(String orderId) async {
    await AuthService().requireAdmin();
    await _dbRef.child(orderId).remove();
  }
}
