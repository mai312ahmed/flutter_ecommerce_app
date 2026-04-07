import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/core/error/firebase_error_handler.dart';
import 'package:injectable/injectable.dart';
import '../models/wallet_transaction_model.dart';
import 'wallet_remote_data_source.dart';

@LazySingleton(as: WalletRemoteDataSource)
class WalletFirestoreDataSource implements WalletRemoteDataSource {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  WalletFirestoreDataSource(this._firestore, this._auth);

  String get _userId {
    final user = _auth.currentUser;
    if (user == null) {
      throw AuthException(message: 'errors.auth.unauthenticated');
    }
    return user.uid;
  }

  DocumentReference get _userDoc => _firestore.collection('users').doc(_userId);

  CollectionReference get _transactionsCollection =>
      _userDoc.collection('wallet_transactions');

  @override
  Future<double> getBalance() async {
    try {
      final doc = await _userDoc.get();
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        return (data['walletBalance'] as num?)?.toDouble() ?? 0.0;
      }
      return 0.0;
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<List<WalletTransactionModel>> getTransactions() async {
    try {
      final snapshot = await _transactionsCollection
          .orderBy('date', descending: true)
          .get();
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return WalletTransactionModel.fromJson(data);
      }).toList();
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> updateBalanceWithTransaction({
    required double newBalance,
    required WalletTransactionModel transaction,
  }) async {
    try {
      final batch = _firestore.batch();

      batch.set(_userDoc, {
        'walletBalance': newBalance,
      }, SetOptions(merge: true));

      final transactionDoc = _transactionsCollection.doc(transaction.id);
      batch.set(transactionDoc, transaction.toJson());

      await batch.commit();
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> updateBalance(double newBalance) async {
    try {
      await _userDoc.set({
        'walletBalance': newBalance,
      }, SetOptions(merge: true));
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> addTransaction(WalletTransactionModel transaction) async {
    try {
      await _transactionsCollection
          .doc(transaction.id)
          .set(transaction.toJson());
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }
}
