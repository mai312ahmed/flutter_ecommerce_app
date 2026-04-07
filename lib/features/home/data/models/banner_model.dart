import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/banner.dart';

class BannerModel extends BannerEntity {
  const BannerModel({
    required super.id,
    required super.imageUrl,
    required super.targetType,
    required super.targetValue,
    super.isActive,
    super.placement,
    super.createdAt,
    super.updatedAt,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json, String id) {
    BannerTargetType parseType(String typeStr) {
      switch (typeStr.toLowerCase()) {
        case 'product':
          return BannerTargetType.product;
        case 'category':
          return BannerTargetType.category;
        case 'subcategory':
          return BannerTargetType.subcategory;
        case 'external_link':
          return BannerTargetType.externalLink;
        case 'offer_page':
          return BannerTargetType.offerPage;
        case 'info_only':
          return BannerTargetType.infoOnly;
        default:
          return BannerTargetType.unknown;
      }
    }

    DateTime? parseDate(dynamic dateData) {
      if (dateData == null) return null;
      if (dateData is Timestamp) return dateData.toDate();
      if (dateData is String) return DateTime.tryParse(dateData);
      return null;
    }

    return BannerModel(
      id: id,
      imageUrl: json['imageUrl'] as String? ?? '',
      targetType: parseType(json['targetType'] as String? ?? ''),
      targetValue: json['targetValue'] as String? ?? '',
      isActive: json['isActive'] as bool? ?? true,
      placement: json['placement'] as String?,
      createdAt: parseDate(json['createdAt']),
      updatedAt: parseDate(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    String typeToStr(BannerTargetType type) {
      switch (type) {
        case BannerTargetType.product:
          return 'product';
        case BannerTargetType.category:
          return 'category';
        case BannerTargetType.subcategory:
          return 'subcategory';
        case BannerTargetType.externalLink:
          return 'external_link';
        case BannerTargetType.offerPage:
          return 'offer_page';
        case BannerTargetType.infoOnly:
          return 'info_only';
        case BannerTargetType.unknown:
          return 'unknown';
      }
    }

    return {
      'imageUrl': imageUrl,
      'targetType': typeToStr(targetType),
      'targetValue': targetValue,
      'isActive': isActive,
      'placement': placement,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : null,
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }
}
