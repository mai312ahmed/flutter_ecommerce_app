import 'package:equatable/equatable.dart';

enum CouponType { percentage, fixed, freeShipping }

class Coupon extends Equatable {
  final String code;
  final String description;
  final CouponType discountType;
  final double discountValue;
  final bool isActive;
  final DateTime? expiryDate;
  final double? minOrderValue;
  final double? maxDiscount; // For percentage coupons
  final double? maxOrderValue; // Just in case, as per request
  final List<String>? applicableCategories;
  final List<String>? usedBy; // List of user IDs who used this coupon
  final int?
  maxUsage; // Maximum number of times this coupon can be used globally
  final int currentUsage; // How many times it has been used
  final bool isSingleUsePerUser; // If true, a user can only use it once
  final List<String>?
  targetUsers; // If somewhat populated, only these users can use the coupon

  const Coupon({
    required this.code,
    required this.description,
    required this.discountType,
    required this.discountValue,
    this.isActive = true,
    this.expiryDate,
    this.minOrderValue,
    this.maxDiscount,
    this.maxOrderValue,
    this.applicableCategories,
    this.usedBy,
    this.maxUsage,
    this.currentUsage = 0,
    this.isSingleUsePerUser = false,
    this.targetUsers,
  });

  factory Coupon.fromJson(Map<String, dynamic> json) {
    return Coupon(
      code: json['code'] as String,
      description: json['description'] as String,
      discountType: CouponType.values.firstWhere(
        (e) => e.toString().split('.').last == json['discountType'] as String,
      ),
      discountValue: (json['discountValue'] as num).toDouble(),
      isActive: json['isActive'] as bool? ?? true,
      expiryDate: json['expiryDate'] != null
          ? DateTime.tryParse(json['expiryDate'] as String)
          : null,
      minOrderValue: (json['minOrderValue'] as num?)?.toDouble(),
      maxDiscount: (json['maxDiscount'] as num?)?.toDouble(),
      maxOrderValue: (json['maxOrderValue'] as num?)?.toDouble(),
      applicableCategories: (json['applicableCategories'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      usedBy: (json['usedBy'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      maxUsage: json['maxUsage'] as int?,
      currentUsage: json['currentUsage'] as int? ?? 0,
      isSingleUsePerUser: json['isSingleUsePerUser'] as bool? ?? false,
      targetUsers: (json['targetUsers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }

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

  @override
  List<Object?> get props => [
    code,
    description,
    discountType,
    discountValue,
    isActive,
    expiryDate,
    minOrderValue,
    maxDiscount,
    maxOrderValue,
    applicableCategories,
    usedBy,
    maxUsage,
    currentUsage,
    isSingleUsePerUser,
    targetUsers,
  ];

  String get discount => discountType == CouponType.percentage
      ? '${discountValue.toStringAsFixed(0)}%'
      : discountType == CouponType.freeShipping
      ? 'Free Shipping'
      : discountValue.toStringAsFixed(0);
}
