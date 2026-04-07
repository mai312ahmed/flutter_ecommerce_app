import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/review.dart';

class Product extends Equatable {
  final int id;

  final String titleAr;

  final String titleEn;

  final double price;

  final double? originalPrice;

  final int? discountPercent;

  final String descriptionAr;

  final String descriptionEn;

  final String category;
  final String? subcategory;
  final String image;

  final List<String>? images;

  final Rating rating;
  final List<String>? colors;
  final List<String>? sizes;
  final List<Review>? reviews;

  final Map<String, dynamic>? specificationsAr;
  final Map<String, dynamic>? specificationsEn;

  final Map<String, List<String>>? colorImages;

  final int? totalStock;
  final Map<String, Map<String, int>>? colorStock;

  const Product({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.price,
    this.originalPrice,
    this.discountPercent,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.category,
    this.subcategory,
    required this.image,
    this.images,
    required this.rating,
    this.colors,
    this.sizes,
    this.reviews,
    this.specificationsAr,
    this.specificationsEn,
    this.colorImages,
    this.totalStock,
    this.colorStock,
  });

  String localizedTitle(String locale) => locale == 'ar' ? titleAr : titleEn;

  String localizedDescription(String locale) =>
      locale == 'ar' ? descriptionAr : descriptionEn;

  Map<String, dynamic>? localizedSpecs(String locale) =>
      locale == 'ar' ? specificationsAr : specificationsEn;

  double get discountedPrice {
    if (discountPercent != null && discountPercent! > 0) {
      return price * (1 - discountPercent! / 100);
    }
    return price;
  }

  bool get hasDiscount => discountPercent != null && discountPercent! > 0;

  @override
  List<Object?> get props => [
    id,
    titleAr,
    titleEn,
    price,
    originalPrice,
    discountPercent,
    descriptionAr,
    descriptionEn,
    category,
    subcategory,
    image,
    images,
    rating,
    colors,
    sizes,
    reviews,
    specificationsAr,
    specificationsEn,
    colorImages,
    totalStock,
    colorStock,
  ];
}

class Rating extends Equatable {
  final double rate;
  final int count;

  const Rating({required this.rate, required this.count});

  @override
  List<Object?> get props => [rate, count];
}
