import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import '../../domain/entities/wallet_transaction.dart';

part 'wallet_transaction_model.g.dart';

@HiveType(typeId: 7)
class WalletTransactionModel extends WalletTransaction {
  @override
  @HiveField(0)
  String get id => super.id;

  @override
  @HiveField(1)
  double get amount => super.amount;

  @override
  @HiveField(2)
  DateTime get date => super.date;

  @HiveField(3)
  final String typeString;

  @override
  @HiveField(4)
  String get description => super.description;

  WalletTransactionModel({
    required super.id,
    required super.amount,
    required super.date,
    required this.typeString,
    required super.description,
  }) : super(
         type: TransactionType.values.firstWhere(
           (e) => e.name == typeString || e.toString() == typeString,
           orElse: () => TransactionType.purchase,
         ),
       );

  factory WalletTransactionModel.fromEntity(WalletTransaction transaction) {
    return WalletTransactionModel(
      id: transaction.id,
      amount: transaction.amount,
      date: transaction.date,
      typeString: transaction.type.name,
      description: transaction.description,
    );
  }

  factory WalletTransactionModel.fromJson(Map<String, dynamic> json) {
    DateTime parsedDate;
    final dynamic dateData = json['date'];
    if (dateData is Timestamp) {
      parsedDate = dateData.toDate();
    } else if (dateData is String) {
      parsedDate = DateTime.tryParse(dateData) ?? DateTime.now();
    } else {
      parsedDate = DateTime.now();
    }

    return WalletTransactionModel(
      id: json['id']?.toString() ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      date: parsedDate,
      typeString: json['typeString']?.toString() ?? 'purchase',
      description: json['description']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'date': Timestamp.fromDate(date),
      'typeString': typeString,
      'description': description,
    };
  }
}
