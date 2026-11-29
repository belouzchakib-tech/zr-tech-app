import 'package:firebase_database/firebase_database.dart';
import '../models/ledger_transaction_model.dart';
import '../services/auth_service.dart';

class LedgerService {

  static final LedgerService _instance = LedgerService._internal();
  factory LedgerService() => _instance;
  LedgerService._internal();

  DatabaseReference get _dbRef => FirebaseDatabase.instance.ref();

  Future<List<LedgerTransaction>> getTransactions(String userId) async {
    await AuthService().requireAdmin();
    final snapshot = await _dbRef
        .child('ledger')
        .child(userId)
        .child('transactions')
        .get();

    if (!snapshot.exists || snapshot.value == null) return [];

    final rawData = snapshot.value;
    if (rawData is! Map) return [];

    final List<LedgerTransaction> transactions = [];
    for (final entry in rawData.entries) {
      if (entry.value is Map) {
        final txMap = <String, dynamic>{};
        (entry.value as Map).forEach((key, value) {
          txMap[key.toString()] = value;
        });
        transactions.add(
          LedgerTransaction.fromMap(entry.key.toString(), txMap),
        );
      }
    }

    transactions.sort((a, b) => b.date.compareTo(a.date));
    return transactions;
  }

  Future<void> addTransaction(String userId, LedgerTransaction tx) async {
    await AuthService().requireAdmin();
    await _dbRef
        .child('ledger')
        .child(userId)
        .child('transactions')
        .push()
        .set(tx.toMap());
  }

  Future<void> deleteTransaction(String userId, String txId) async {
    await AuthService().requireAdmin();
    await _dbRef
        .child('ledger')
        .child(userId)
        .child('transactions')
        .child(txId)
        .remove();
  }

  Future<List<LedgerTransaction>> getOrderTransactions(String userId, String orderId) async {
    final all = await getTransactions(userId);
    return all.where((tx) => tx.orderId == orderId).toList();
  }
}
