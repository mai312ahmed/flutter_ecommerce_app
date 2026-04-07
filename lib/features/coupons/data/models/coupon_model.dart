import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_ecommerce_app/features/coupons/domain/entities/coupon.dart';

class CouponModel extends Coupon {
  const CouponModel({
    required super.code,
    required super.description,
    required super.discountType,
    required super.discountValue,
    super.isActive = true,
    super.expiryDate,
    super.minOrderValue,
    super.maxDiscount,
    super.maxOrderValue,
    super.applicableCategories,
    super.usedBy,
    super.maxUsage,
    super.currentUsage = 0,
    super.isSingleUsePerUser = false,
    super.targetUsers,
  });

  factory CouponModel.fromJson(Map<String, dynamic> json, {String? documentId}) {
    final String code = (json['code'] as String?) ?? documentId ?? '';
    final String description = json['description'] as String? ?? '';

    final String typeStr = (json['discountType'] ?? json['type'] ?? 'fixed')
        .toString()
        .toLowerCase();
    final CouponType discountType = CouponType.values.firstWhere(
      (e) =>
          e.toString().split('.').last.toLowerCase() == typeStr ||
          (typeStr == 'percentage' && e == CouponType.percentage) ||
          (typeStr == 'fixed' && e == CouponType.fixed) ||
          (typeStr == 'shipping' && e == CouponType.freeShipping),
      orElse: () => CouponType.fixed,
    );

    DateTime? parseDate(dynamic value) {
      if (value == null) return null;
      if (value is Timestamp) return value.toDate();
      if (value is String) return DateTime.tryParse(value);
      return null;
    }

    return CouponModel(
      code: code,
      description: description,
      discountType: discountType,
      discountValue: (json['discountValue'] ?? json['value'] ?? 0.0).toDouble(),
      isActive: json['isActive'] as bool? ?? true,
      expiryDate: parseDate(json['expiryDate']),
      minOrderValue: (json['minOrderValue'] as num?)?.toDouble(),
      maxDiscount: (json['maxDiscount'] as num?)?.toDouble(),
      maxOrderValue: (json['maxOrderValue'] as num?)?.toDouble(),
      applicableCategories: (json['applicableCategories'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      usedBy: (json['usedBy'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      maxUsage: json['maxUsage'] as int?,
      currentUsage: json['currentUsage'] as int? ?? 0,
      isSingleUsePerUser: json['isSingleUsePerUser'] as bool? ?? false,
      targetUsers: (json['targetUsers'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'description': description,
      'discountType': discountType.toString().split('.').last,
      'discountValue': discountValue,
      'isActive': isActive,
      'expiryDate': expiryDate?.toIso8601String(),
      'minOrderValue': minOrderValue,
      'maxDiscount': maxDiscount,
      'maxOrderValue': maxOrderValue,
      'applicableCategories': applicableCategories,
      'usedBy': usedBy,
      'maxUsage': maxUsage,
      'currentUsage': currentUsage,
      'isSingleUsePerUser': isSingleUsePerUser,
      'targetUsers': targetUsers,
    };
  }
}
