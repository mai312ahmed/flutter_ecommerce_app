import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final String key;
  final String image;

  const Category({required this.key, required this.image});

  @override
  List<Object?> get props => [key, image];
}
