import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import 'package:hive/hive.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order.dart';
import 'package:flutter_ecommerce_app/features/orders/data/models/order_item_model.dart';

part 'order_model.g.dart';

OrderStatus _parseOrderStatus(String statusString) {
  try {
    return OrderStatus.values.firstWhere((e) => e.name == statusString);
  } catch (_) {}

  switch (statusString.toLowerCase()) {
    case 'pending':
      return OrderStatus.received;
    case 'processing':
      return OrderStatus.processing;
    case 'shipped':
      return OrderStatus.shipped;
    case 'delivered':
      return OrderStatus.delivered;
    case 'cancelled':
      return OrderStatus.cancelled;
    default:
      return OrderStatus.received;
  }
}

@HiveType(typeId: 11)
class OrderStatusHistoryItemModel extends OrderStatusHistoryItem {
  @HiveField(0)
  final String statusString;
  @override
  @HiveField(1)
  DateTime get date => super.date;

  OrderStatusHistoryItemModel({required this.statusString, required super.date})
    : super(status: _parseOrderStatus(statusString));

  factory OrderStatusHistoryItemModel.fromEntity(
    OrderStatusHistoryItem entity,
  ) {
    return OrderStatusHistoryItemModel(
      statusString: entity.status.name,
      date: entity.date,
    );
  }

  factory OrderStatusHistoryItemModel.fromJson(Map<String, dynamic> json) {
    return OrderStatusHistoryItemModel(
      statusString: json['statusString'] as String,
      date: json['date'] is String
          ? DateTime.parse(json['date'] as String)
          : (json['date'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'statusString': statusString, 'date': Timestamp.fromDate(date)};
  }
}

@HiveType(typeId: 4)
class OrderModel extends Order {
  @override
  @HiveField(0)
  String get id => super.id;

  @override
  @HiveField(1)
  DateTime get date => super.date;

  @override
  @HiveField(2)
  double get finalPrice => super.finalPrice;

  @HiveField(3)
  final String statusString;

  @HiveField(4)
  final List<OrderItemModel> orderItemsModel;

  @override
  @HiveField(5)
  String get shippingAddress => super.shippingAddress;

  @override
  @HiveField(6, defaultValue: 'credit_card')
  String get paymentMethod => super.paymentMethod;

  @HiveField(7)
  final List<OrderStatusHistoryItemModel> statusHistoryModel;

  @override
  @HiveField(8)
  String get userId => super.userId;

  @override
  @HiveField(9)
  double get priceBeforeDiscount => super.priceBeforeDiscount;

  @override
  @HiveField(10)
  bool get isFreeShipping => super.isFreeShipping;

  @override
  @HiveField(13, defaultValue: 0.0)
  double get deliveryFee => super.deliveryFee;

  @override
  @HiveField(11)
  List<int> get productIds => super.productIds;

  @override
  @HiveField(12)
  List<int> get quantities => super.quantities;

  OrderModel({
    required super.id,
    required super.userId,
    required super.date,
    required super.finalPrice,
    required super.priceBeforeDiscount,
    required super.isFreeShipping,
    required super.deliveryFee,
    required this.statusString,
    required this.orderItemsModel,
    required super.productIds,
    required super.quantities,
    required super.shippingAddress,
    required super.paymentMethod,
    this.statusHistoryModel = const [],
  }) : super(
         status: _parseOrderStatus(statusString),
         items: orderItemsModel,
         statusHistory: statusHistoryModel,
       );

  factory OrderModel.fromEntity(Order order) {
    return OrderModel(
      id: order.id,
      userId: order.userId,
      date: order.date,
      finalPrice: order.finalPrice,
      priceBeforeDiscount: order.priceBeforeDiscount,
      isFreeShipping: order.isFreeShipping,
      deliveryFee: order.deliveryFee,
      statusString: order.status.name,
      orderItemsModel: order.items
          .map((item) => OrderItemModel.fromEntity(item))
          .toList(),
      productIds: order.productIds,
      quantities: order.quantities,
      shippingAddress: order.shippingAddress,
      paymentMethod: order.paymentMethod,
      statusHistoryModel: order.statusHistory
          .map((item) => OrderStatusHistoryItemModel.fromEntity(item))
          .toList(),
    );
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String? ?? '',
      userId: json['userId'] as String? ?? '',
      date: json['date'] != null
          ? (json['date'] is String
                ? DateTime.parse(json['date'] as String)
                : (json['date'] as Timestamp).toDate())
          : (json['createdAt'] != null
                ? (json['createdAt'] is String
                      ? DateTime.parse(json['createdAt'] as String)
                      : (json['createdAt'] as Timestamp).toDate())
                : (json['server_timestamp'] != null
                      ? (json['server_timestamp'] is String
                            ? DateTime.parse(json['server_timestamp'] as String)
                            : (json['server_timestamp'] as Timestamp).toDate())
                      : DateTime.now())),
      finalPrice:
          (json['finalPrice'] as num?)?.toDouble() ??
          (json['totalAmount'] as num?)?.toDouble() ??
          0.0,
      priceBeforeDiscount:
          (json['priceBeforeDiscount'] as num?)?.toDouble() ?? 0.0,
      isFreeShipping: json['isFreeShipping'] as bool? ?? false,
      deliveryFee: (json['deliveryFee'] as num?)?.toDouble() ?? 0.0,
      statusString:
          json['statusString'] as String? ??
          json['status'] as String? ??
          'received',
      orderItemsModel:
          (json['orderItemsModel'] as List?)
              ?.map(
                (item) => OrderItemModel.fromJson(item as Map<String, dynamic>),
              )
              .toList() ??
          (json['items'] as List?)
              ?.map(
                (item) => OrderItemModel.fromJson(item as Map<String, dynamic>),
              )
              .toList() ??
          [],
      productIds: (json['productIds'] as List?)?.cast<int>() ?? [],
      quantities: (json['quantities'] as List?)?.cast<int>() ?? [],
      shippingAddress: json['shippingAddress'] as String? ?? '',
      paymentMethod: json['paymentMethod'] as String? ?? 'credit_card',
      statusHistoryModel: json['statusHistoryModel'] != null
          ? (json['statusHistoryModel'] as List)
                .map(
                  (item) => OrderStatusHistoryItemModel.fromJson(
                    item as Map<String, dynamic>,
                  ),
                )
                .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'date': Timestamp.fromDate(date),
      'finalPrice': finalPrice,
      'priceBeforeDiscount': priceBeforeDiscount,
      'isFreeShipping': isFreeShipping,
      'deliveryFee': deliveryFee,
      'statusString': statusString,
      'orderItemsModel': orderItemsModel.map((item) => item.toJson()).toList(),
      'productIds': productIds,
      'quantities': quantities,
      'shippingAddress': shippingAddress,
      'paymentMethod': paymentMethod,
      'statusHistoryModel': statusHistoryModel
          .map((item) => item.toJson())
          .toList(),
    };
  }
}
