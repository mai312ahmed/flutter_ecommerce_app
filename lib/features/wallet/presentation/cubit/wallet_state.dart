import 'package:equatable/equatable.dart';
import '../../domain/entities/wallet_transaction.dart';

enum WalletStatus { initial, loading, loaded, error }

class WalletState extends Equatable {
  final WalletStatus status;
  final double balance;
  final List<WalletTransaction> transactions;
  final String? errorMessage;

  const WalletState({
    this.status = WalletStatus.initial,
    this.balance = 0.0,
    this.transactions = const [],
    this.errorMessage,
  });

  WalletState copyWith({
    WalletStatus? status,
    double? balance,
    List<WalletTransaction>? transactions,
    String? errorMessage,
  }) {
    return WalletState(
      status: status ?? this.status,
      balance: balance ?? this.balance,
      transactions: transactions ?? this.transactions,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, balance, transactions, errorMessage];
}
