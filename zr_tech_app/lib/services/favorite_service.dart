import 'package:firebase_database/firebase_database.dart';

class FavoriteService {
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref();

  Future<bool> toggleFavorite({
    required String userId,
    required String productId,
    required String shoppingType,
    required String categoryId,
    required String subcategoryId,
  }) async {
    final favRef = _dbRef.child('favorites').child(userId).child(productId);
    final snapshot = await favRef.get();
    final wasFavorited = snapshot.exists && snapshot.value == true;

    final countRef = _dbRef
        .child('products')
        .child(shoppingType)
        .child(categoryId)
        .child(subcategoryId)
        .child(productId)
        .child('favorites_count');

    if (wasFavorited) {

      await favRef.remove();

      await countRef.runTransaction((value) {
        final current = (value as int?) ?? 0;
        return Transaction.success(current > 0 ? current - 1 : 0);
      });
      return false;
    } else {

      await favRef.set(true);

      await countRef.runTransaction((value) {
        final current = (value as int?) ?? 0;
        return Transaction.success(current + 1);
      });
      return true;
    }
  }

  Future<bool> isFavorited(String userId, String productId) async {
    final snapshot =
        await _dbRef.child('favorites').child(userId).child(productId).get();
    return snapshot.exists && snapshot.value == true;
  }

  Future<int> getFavoritesCount({
    required String shoppingType,
    required String categoryId,
    required String subcategoryId,
    required String productId,
  }) async {
    final snapshot = await _dbRef
        .child('products')
        .child(shoppingType)
        .child(categoryId)
        .child(subcategoryId)
        .child(productId)
        .child('favorites_count')
        .get();
    return (snapshot.value as int?) ?? 0;
  }

  Stream<bool> listenToFavorite(String userId, String productId) {
    return _dbRef
        .child('favorites')
        .child(userId)
        .child(productId)
        .onValue
        .map((event) => event.snapshot.exists && event.snapshot.value == true);
  }

  Stream<int> listenToFavoritesCount({
    required String shoppingType,
    required String categoryId,
    required String subcategoryId,
    required String productId,
  }) {
    return _dbRef
        .child('products')
        .child(shoppingType)
        .child(categoryId)
        .child(subcategoryId)
        .child(productId)
        .child('favorites_count')
        .onValue
        .map((event) => (event.snapshot.value as int?) ?? 0);
  }

  Future<Map<String, bool>> getUserFavorites(String userId) async {
    final snapshot = await _dbRef.child('favorites').child(userId).get();
    if (!snapshot.exists || snapshot.value == null) return {};
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    return data.map((key, value) => MapEntry(key, value == true));
  }

  Stream<Map<String, bool>> listenToUserFavorites(String userId) {
    return _dbRef.child('favorites').child(userId).onValue.map((event) {
      if (!event.snapshot.exists || event.snapshot.value == null) return {};
      final data = Map<String, dynamic>.from(event.snapshot.value as Map);
      return data.map((key, value) => MapEntry(key, value == true));
    });
  }
}
