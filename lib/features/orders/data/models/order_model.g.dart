// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OrderStatusHistoryItemModelAdapter
    extends TypeAdapter<OrderStatusHistoryItemModel> {
  @override
  final int typeId = 11;

  @override
  OrderStatusHistoryItemModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OrderStatusHistoryItemModel(
      statusString: fields[0] as String,
      date: fields[1] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, OrderStatusHistoryItemModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.statusString)
      ..writeByte(1)
      ..write(obj.date);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OrderStatusHistoryItemModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OrderModelAdapter extends TypeAdapter<OrderModel> {
  @override
  final int typeId = 4;

  @override
  OrderModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OrderModel(
      id: fields[0] as String,
      userId: fields[8] as String,
      date: fields[1] as DateTime,
      finalPrice: fields[2] as double,
      priceBeforeDiscount: fields[9] as double,
      isFreeShipping: fields[10] as bool,
      deliveryFee: fields[13] == null ? 0.0 : fields[13] as double,
      statusString: fields[3] as String,
      orderItemsModel: (fields[4] as List).cast<OrderItemModel>(),
      productIds: (fields[11] as List).cast<int>(),
      quantities: (fields[12] as List).cast<int>(),
      shippingAddress: fields[5] as String,
      paymentMethod: fields[6] == null ? 'credit_card' : fields[6] as String,
      statusHistoryModel:
          (fields[7] as List).cast<OrderStatusHistoryItemModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, OrderModel obj) {
    writer
      ..writeByte(14)
      ..writeByte(3)
      ..write(obj.statusString)
      ..writeByte(4)
      ..write(obj.orderItemsModel)
      ..writeByte(7)
      ..write(obj.statusHistoryModel)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.finalPrice)
      ..writeByte(5)
      ..write(obj.shippingAddress)
      ..writeByte(6)
      ..write(obj.paymentMethod)
      ..writeByte(8)
      ..write(obj.userId)
      ..writeByte(9)
      ..write(obj.priceBeforeDiscount)
      ..writeByte(10)
      ..write(obj.isFreeShipping)
      ..writeByte(13)
      ..write(obj.deliveryFee)
      ..writeByte(11)
      ..write(obj.productIds)
      ..writeByte(12)
      ..write(obj.quantities);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OrderModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
