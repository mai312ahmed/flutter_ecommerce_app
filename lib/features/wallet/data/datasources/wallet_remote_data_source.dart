import '../models/wallet_transaction_model.dart';

abstract class WalletRemoteDataSource {
  Future<double> getBalance();
  Future<List<WalletTransactionModel>> getTransactions();
  Future<void> updateBalanceWithTransaction({
    required double newBalance,
    required WalletTransactionModel transaction,
  });
  Future<void> updateBalance(double newBalance);
  Future<void> addTransaction(WalletTransactionModel transaction);
}
