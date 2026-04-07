import 'package:equatable/equatable.dart';

enum BannerTargetType {
  product,
  category,
  subcategory,
  externalLink,
  offerPage,
  infoOnly,
  unknown,
}

class BannerEntity extends Equatable {
  final String id;
  final String imageUrl;
  final BannerTargetType targetType;
  final String targetValue;
  final bool isActive;
  final String? placement;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const BannerEntity({
    required this.id,
    required this.imageUrl,
    required this.targetType,
    required this.targetValue,
    this.isActive = true,
    this.placement,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    imageUrl,
    targetType,
    targetValue,
    isActive,
    placement,
    createdAt,
    updatedAt,
  ];
}
