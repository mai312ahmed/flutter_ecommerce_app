// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProductModelAdapter extends TypeAdapter<ProductModel> {
  @override
  final int typeId = 0;

  @override
  ProductModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProductModel(
      id: fields[0] as int,
      titleAr: fields[1] as String,
      titleEn: fields[2] as String,
      price: fields[3] as double,
      originalPrice: fields[17] as double?,
      discountPercent: fields[18] as int?,
      descriptionAr: fields[4] as String,
      descriptionEn: fields[5] as String,
      category: fields[6] as String,
      subcategory: fields[7] as String?,
      image: fields[8] as String,
      images: (fields[9] as List?)?.cast<String>(),
      rating: fields[10] as RatingModel,
      colors: (fields[11] as List?)?.cast<String>(),
      sizes: (fields[12] as List?)?.cast<String>(),
      reviews: (fields[13] as List?)?.cast<ReviewModel>(),
      specificationsAr: (fields[15] as Map?)?.cast<String, dynamic>(),
      specificationsEn: (fields[16] as Map?)?.cast<String, dynamic>(),
      colorImages: (fields[14] as Map?)?.map((dynamic k, dynamic v) =>
          MapEntry(k as String, (v as List).cast<String>())),
      totalStock: fields[19] as int?,
      colorStock: (fields[20] as Map?)?.map((dynamic k, dynamic v) =>
          MapEntry(k as String, (v as Map).cast<String, int>())),
    );
  }

  @override
  void write(BinaryWriter writer, ProductModel obj) {
    writer
      ..writeByte(21)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.titleAr)
      ..writeByte(2)
      ..write(obj.titleEn)
      ..writeByte(3)
      ..write(obj.price)
      ..writeByte(4)
      ..write(obj.descriptionAr)
      ..writeByte(5)
      ..write(obj.descriptionEn)
      ..writeByte(6)
      ..write(obj.category)
      ..writeByte(7)
      ..write(obj.subcategory)
      ..writeByte(8)
      ..write(obj.image)
      ..writeByte(9)
      ..write(obj.images)
      ..writeByte(10)
      ..write(obj.rating)
      ..writeByte(11)
      ..write(obj.colors)
      ..writeByte(12)
      ..write(obj.sizes)
      ..writeByte(13)
      ..write(obj.reviews)
      ..writeByte(14)
      ..write(obj.colorImages)
      ..writeByte(15)
      ..write(obj.specificationsAr)
      ..writeByte(16)
      ..write(obj.specificationsEn)
      ..writeByte(17)
      ..write(obj.originalPrice)
      ..writeByte(18)
      ..write(obj.discountPercent)
      ..writeByte(19)
      ..write(obj.totalStock)
      ..writeByte(20)
      ..write(obj.colorStock);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class RatingModelAdapter extends TypeAdapter<RatingModel> {
  @override
  final int typeId = 1;

  @override
  RatingModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RatingModel(
      rate: fields[0] as double,
      count: fields[1] as int,
    );
  }

  @override
  void write(BinaryWriter writer, RatingModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.rate)
      ..writeByte(1)
      ..write(obj.count);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RatingModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
      id: (json['id'] as num).toInt(),
      titleAr: json['titleAr'] as String,
      titleEn: json['titleEn'] as String,
      price: (json['price'] as num).toDouble(),
      originalPrice: (json['originalPrice'] as num?)?.toDouble(),
      discountPercent: (json['discountPercent'] as num?)?.toInt(),
      descriptionAr: json['descriptionAr'] as String,
      descriptionEn: json['descriptionEn'] as String,
      category: json['category'] as String,
      subcategory: json['subcategory'] as String?,
      image: json['image'] as String,
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      rating: RatingModel.fromJson(json['rating'] as Map<String, dynamic>),
      colors:
          (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList(),
      sizes:
          (json['sizes'] as List<dynamic>?)?.map((e) => e as String).toList(),
      reviews: (json['reviews'] as List<dynamic>?)
          ?.map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      specificationsAr: json['specificationsAr'] as Map<String, dynamic>?,
      specificationsEn: json['specificationsEn'] as Map<String, dynamic>?,
      colorImages: (json['colorImages'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
      ),
      totalStock: (json['totalStock'] as num?)?.toInt(),
      colorStock: (json['colorStock'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, Map<String, int>.from(e as Map)),
      ),
    );

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'titleAr': instance.titleAr,
      'titleEn': instance.titleEn,
      'price': instance.price,
      'descriptionAr': instance.descriptionAr,
      'descriptionEn': instance.descriptionEn,
      'category': instance.category,
      'subcategory': instance.subcategory,
      'image': instance.image,
      'images': instance.images,
      'rating': instance.rating.toJson(),
      'colors': instance.colors,
      'sizes': instance.sizes,
      'reviews': instance.reviews?.map((e) => e.toJson()).toList(),
      'colorImages': instance.colorImages,
      'specificationsAr': instance.specificationsAr,
      'specificationsEn': instance.specificationsEn,
      'originalPrice': instance.originalPrice,
      'discountPercent': instance.discountPercent,
      'totalStock': instance.totalStock,
      'colorStock': instance.colorStock,
    };

RatingModel _$RatingModelFromJson(Map<String, dynamic> json) => RatingModel(
      rate: (json['rate'] as num).toDouble(),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$RatingModelToJson(RatingModel instance) =>
    <String, dynamic>{
      'rate': instance.rate,
      'count': instance.count,
    };
