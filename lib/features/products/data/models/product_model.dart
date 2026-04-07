import 'package:flutter_ecommerce_app/features/products/data/models/review_model.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';

part 'product_model.g.dart';

@JsonSerializable(explicitToJson: true)
@HiveType(typeId: 0)
class ProductModel extends Product {
  @override
  @HiveField(0)
  int get id => super.id;

  @override
  @HiveField(1)
  String get titleAr => super.titleAr;

  @override
  @HiveField(2)
  String get titleEn => super.titleEn;

  @override
  @HiveField(3)
  double get price => super.price;

  @override
  @HiveField(4)
  String get descriptionAr => super.descriptionAr;

  @override
  @HiveField(5)
  String get descriptionEn => super.descriptionEn;

  @override
  @HiveField(6)
  String get category => super.category;

  @override
  @HiveField(7)
  String? get subcategory => super.subcategory;

  @override
  @HiveField(8)
  String get image => super.image;

  @override
  @HiveField(9)
  List<String>? get images => super.images;

  @override
  @HiveField(10)
  RatingModel get rating => super.rating as RatingModel;

  @override
  @HiveField(11)
  List<String>? get colors => super.colors;

  @override
  @HiveField(12)
  List<String>? get sizes => super.sizes;

  @override
  @HiveField(13)
  List<ReviewModel>? get reviews => super.reviews as List<ReviewModel>?;

  @override
  @HiveField(14)
  Map<String, List<String>>? get colorImages => super.colorImages;

  @override
  @HiveField(15)
  Map<String, dynamic>? get specificationsAr => super.specificationsAr;

  @override
  @HiveField(16)
  Map<String, dynamic>? get specificationsEn => super.specificationsEn;

  @override
  @HiveField(17)
  double? get originalPrice => super.originalPrice;

  @override
  @HiveField(18)
  int? get discountPercent => super.discountPercent;

  @override
  @HiveField(19)
  int? get totalStock => super.totalStock;

  @override
  @HiveField(20)
  Map<String, Map<String, int>>? get colorStock => super.colorStock;

  const ProductModel({
    required super.id,
    required super.titleAr,
    required super.titleEn,
    required super.price,
    super.originalPrice,
    super.discountPercent,
    required super.descriptionAr,
    required super.descriptionEn,
    required super.category,
    super.subcategory,
    required super.image,
    super.images,
    required RatingModel rating,
    super.colors,
    super.sizes,
    List<ReviewModel>? reviews,
    super.specificationsAr,
    super.specificationsEn,
    super.colorImages,
    super.totalStock,
    super.colorStock,
  }) : super(
          rating: rating,
          reviews: reviews,
        );

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    // Normalization before passing to generated _$ProductModelFromJson
    json['id'] = (json['id'] as num?)?.toInt() ?? 0;
    json['price'] = (json['price'] as num?)?.toDouble() ?? 0.0;
    json['originalPrice'] = (json['originalPrice'] ?? json['oldPrice'] as num?)?.toDouble();

    // Fallbacks for localized fields
    json['titleAr'] ??= json['title'] ?? '';
    json['titleEn'] ??= json['title'] ?? '';
    json['descriptionAr'] ??= json['description'] ?? '';
    json['descriptionEn'] ??= json['description'] ?? '';

    // Category keys normalization
    json['category'] = _fullKey(json['category'], 'categories');
    if (json['subcategory'] != null) {
      json['subcategory'] = _fullKey(json['subcategory'], 'subcategories');
    }

    // Ensure rating is handled
    if (json['rating'] == null) json['rating'] = {'rate': 0.0, 'count': 0};

    return _$ProductModelFromJson(json);
  }

  static String _fullKey(dynamic v, String p) {
    if (v == null) return '';
    String val = v.toString();
    if (val.contains('.')) return val;
    return '$p.${val.toLowerCase().replaceAll(' ', '_').replaceAll("'", "").replaceAll("&", "and").replaceAll("-", "_")}';
  }

  factory ProductModel.fromEntity(Product product) {
    return ProductModel(
      id: product.id,
      titleAr: product.titleAr,
      titleEn: product.titleEn,
      price: product.price,
      originalPrice: product.originalPrice,
      discountPercent: product.discountPercent,
      descriptionAr: product.descriptionAr,
      descriptionEn: product.descriptionEn,
      category: product.category,
      subcategory: product.subcategory,
      image: product.image,
      images: product.images,
      rating: RatingModel.fromEntity(product.rating),
      colors: product.colors,
      sizes: product.sizes,
      reviews: product.reviews?.map((e) => ReviewModel.fromEntity(e)).toList(),
      specificationsAr: product.specificationsAr,
      specificationsEn: product.specificationsEn,
      colorImages: product.colorImages,
      totalStock: product.totalStock,
      colorStock: product.colorStock,
    );
  }

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}

@JsonSerializable()
@HiveType(typeId: 1)
class RatingModel extends Rating {
  @override
  @HiveField(0)
  double get rate => super.rate;

  @override
  @HiveField(1)
  int get count => super.count;

  const RatingModel({required super.rate, required super.count});

  factory RatingModel.fromJson(Map<String, dynamic> json) => _$RatingModelFromJson(json);

  factory RatingModel.fromEntity(Rating rating) =>
      RatingModel(rate: rating.rate, count: rating.count);

  Map<String, dynamic> toJson() => _$RatingModelToJson(this);
}
