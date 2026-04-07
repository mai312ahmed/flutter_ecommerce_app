import 'package:hive/hive.dart';

import '../models/wallet_transaction_model.dart';

abstract class WalletLocalDataSource {
  Future<double> getBalance();
  Future<List<WalletTransactionModel>> getTransactions();
  Future<void> setBalance(double balance);
  Future<void> setTransactions(List<WalletTransactionModel> transactions);
  Future<void> addTransaction(WalletTransactionModel transaction);
}

class WalletLocalDataSourceImpl implements WalletLocalDataSource {
  final Box box; // We'll inject the opened box

  WalletLocalDataSourceImpl({required this.box});

  static const String _balanceKey = 'balance';
  static const String _transactionsKey = 'transactions';

  @override
  Future<double> getBalance() async {
    return box.get(_balanceKey, defaultValue: 0.0);
  }

  @override
  Future<List<WalletTransactionModel>> getTransactions() async {
    final dynamic data = box.get(_transactionsKey, defaultValue: []);
    if (data is List) {
      return data.cast<WalletTransactionModel>();
    }
    return [];
  }

  @override
  Future<void> setBalance(double balance) async {
    await box.put(_balanceKey, balance);
  }

  @override
  Future<void> setTransactions(List<WalletTransactionModel> transactions) async {
    await box.put(_transactionsKey, transactions);
  }

  @override
  Future<void> addTransaction(WalletTransactionModel transaction) async {
    final transactions = await getTransactions();
    transactions.insert(0, transaction);
    await box.put(_transactionsKey, transactions);
  }
}
