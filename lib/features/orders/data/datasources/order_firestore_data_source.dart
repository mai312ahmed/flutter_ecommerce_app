import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/core/error/firebase_error_handler.dart';
import 'package:flutter_ecommerce_app/features/orders/data/datasources/order_remote_data_source.dart';
import 'package:flutter_ecommerce_app/features/orders/data/models/order_model.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: OrderRemoteDataSource)
class OrderFirestoreDataSource implements OrderRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  String get userId => _auth.currentUser?.uid ?? '';

  @override
  Future<List<OrderModel>> getOrders() async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        throw ServerException(message: 'User not authenticated');
      }

      final snapshot = await _firestore
          .collection('orders')
          .where('userId', isEqualTo: user.uid)
          .get();

      final orders = snapshot.docs.map((doc) {
        return OrderModel.fromJson(doc.data());
      }).toList();

      // Manual sorting to bypass Firestore index requirement
      orders.sort((a, b) => b.date.compareTo(a.date));

      return orders;
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<OrderModel> placeOrder(OrderModel order) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        throw ServerException(message: 'User not authenticated');
      }

      await _firestore.runTransaction((transaction) async {
        // 1. Read all products first to avoid transaction mixing reads/writes
        Map<int, DocumentSnapshot> productSnapshots = {};
        for (var item in order.orderItemsModel) {
          final productRef = _firestore
              .collection('products')
              .doc(item.productId.toString());
          final snapshot = await transaction.get(productRef);
          productSnapshots[item.productId] = snapshot;
        }

        // 2. Check stock for all products
        for (var item in order.orderItemsModel) {
          final snapshot = productSnapshots[item.productId]!;
          if (!snapshot.exists) {
            throw ServerException(
              message: 'Product ${item.productTitle} not found.',
            );
          }

          final data = snapshot.data() as Map<String, dynamic>?;
          int currentStock = data?['stock'] ?? 0;

          if (item.color != null || item.size != null) {
            final colorStock = data?['colorStock'] as Map<String, dynamic>?;
            if (colorStock != null) {
              final colorKey = item.color ?? 'default';
              final sizesMap = colorStock[colorKey] as Map<String, dynamic>?;
              if (sizesMap != null && item.size != null) {
                currentStock = (sizesMap[item.size!] as num?)?.toInt() ?? 0;
              }
            }
          }

          if (currentStock < item.quantity) {
            throw OutOfStockException(
              message: item.productTitle,
              productId: item.productId.toString(),
            );
          }
        }

        // 3. Deduct stock and place order
        for (var item in order.orderItemsModel) {
          final productRef = _firestore
              .collection('products')
              .doc(item.productId.toString());

          final data =
              productSnapshots[item.productId]!.data() as Map<String, dynamic>?;
          int currentTotalStock = data?['stock'] ?? 0;

          Map<String, dynamic> updateData = {
            'stock': currentTotalStock - item.quantity,
          };

          if (item.color != null || item.size != null) {
            final colorStock = data?['colorStock'] as Map<String, dynamic>?;
            if (colorStock != null) {
              final colorKey = item.color ?? 'default';
              final sizesMap = colorStock[colorKey] as Map<String, dynamic>?;

              if (sizesMap != null && item.size != null) {
                int currentVariantStock =
                    (sizesMap[item.size!] as num?)?.toInt() ?? 0;

                // Construct the updated colorStock map for Firebase
                updateData['colorStock.$colorKey.${item.size}'] =
                    currentVariantStock - item.quantity;
              }
            }
          }

          transaction.update(productRef, updateData);
        }

        final orderData = order.toJson();
        orderData['userId'] = user.uid;
        orderData['createdAt'] = FieldValue.serverTimestamp();

        final docRef = _firestore.collection('orders').doc(order.id);
        transaction.set(docRef, orderData);
      });

      return order;
    } catch (e) {
      if (e is OutOfStockException) rethrow;
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> cancelOrder(String orderId) async {
    try {
      final docRef = _firestore.collection('orders').doc(orderId);
      final orderDoc = await docRef.get();
      if (!orderDoc.exists) throw ServerException(message: 'Order not found');

      final currentHistory =
          (orderDoc.data()?['statusHistoryModel'] as List<dynamic>?) ?? [];

      final newHistoryItem = {
        'statusString': 'cancelled',
        'date': Timestamp.now(),
      };

      await docRef.update({
        'statusString': 'cancelled',
        'statusHistoryModel': [...currentHistory, newHistoryItem],
      });
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> returnOrder(String orderId) async {
    try {
      final docRef = _firestore.collection('orders').doc(orderId);
      final orderDoc = await docRef.get();
      if (!orderDoc.exists) throw ServerException(message: 'Order not found');

      final currentHistory =
          (orderDoc.data()?['statusHistoryModel'] as List<dynamic>?) ?? [];

      final newHistoryItem = {
        'statusString': 'returned',
        'date': Timestamp.now(),
      };

      await docRef.update({
        'statusString': 'returned',
        'statusHistoryModel': [...currentHistory, newHistoryItem],
      });
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> cancelReturnOrder(String orderId) async {
    try {
      final docRef = _firestore.collection('orders').doc(orderId);
      final orderDoc = await docRef.get();
      if (!orderDoc.exists) throw ServerException(message: 'Order not found');

      final currentHistory =
          (orderDoc.data()?['statusHistoryModel'] as List<dynamic>?) ?? [];

      final newHistoryItem = {
        'statusString': 'delivered', // Revert to delivered
        'date': Timestamp.now(),
      };

      await docRef.update({
        'statusString': 'delivered',
        'statusHistoryModel': [...currentHistory, newHistoryItem],
      });
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }
}
