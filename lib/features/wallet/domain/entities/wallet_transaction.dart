import 'package:equatable/equatable.dart';

enum TransactionType { deposit, withdrawal, purchase, refund }

class WalletTransaction extends Equatable {
  final String id;
  final double amount;
  final DateTime date;
  final TransactionType type;
  final String description;

  const WalletTransaction({
    required this.id,
    required this.amount,
    required this.date,
    required this.type,
    required this.description,
  });

  @override
  List<Object?> get props => [id, amount, date, type, description];
}
