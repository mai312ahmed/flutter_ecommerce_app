import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/review.dart';

part 'review_model.g.dart';

@HiveType(typeId: 5)
class ReviewModel extends Review {
  const ReviewModel({
    required super.id,
    required super.userName,
    required super.rating,
    required super.comment,
    required super.date,
  });

  @override
  @HiveField(0)
  String get id => super.id;

  @override
  @HiveField(1)
  String get userName => super.userName;

  @override
  @HiveField(2)
  double get rating => super.rating;

  @override
  @HiveField(3)
  String get comment => super.comment;

  @override
  @HiveField(4)
  DateTime get date => super.date;

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id:
          json['id'] as String? ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      userName: json['userName'] as String? ?? 'Anonymous',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      comment: json['comment'] as String? ?? '',
      date: DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.now(),
    );
  }

  factory ReviewModel.fromEntity(Review review) {
    return ReviewModel(
      id: review.id,
      userName: review.userName,
      rating: review.rating,
      comment: review.comment,
      date: review.date,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userName': userName,
      'rating': rating,
      'comment': comment,
      'date': date.toIso8601String(),
    };
  }
}
