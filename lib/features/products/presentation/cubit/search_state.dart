import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/product.dart';

enum SearchStatus { initial, loading, success, failure, empty }

enum SearchSortOption { newest, priceLowToHigh, priceHighToLow, rating }

class SearchState extends Equatable {
  final SearchStatus status;
  final List<Product> products;
  final String? errorMessage;
  final String query;

  final double? minPrice;
  final double? maxPrice;
  final String? selectedCategory;
  final double? minRating;
  final SearchSortOption sortOption;

  const SearchState({
    this.status = SearchStatus.initial,
    this.products = const [],
    this.errorMessage,
    this.query = '',
    this.minPrice,
    this.maxPrice,
    this.selectedCategory,
    this.minRating,
    this.sortOption = SearchSortOption.newest,
  });

  SearchState copyWith({
    SearchStatus? status,
    List<Product>? products,
    String? errorMessage,
    String? query,
    double? minPrice,
    double? maxPrice,
    String? selectedCategory,
    double? minRating,
    SearchSortOption? sortOption,
  }) {
    return SearchState(
      status: status ?? this.status,
      products: products ?? this.products,
      errorMessage: errorMessage ?? this.errorMessage,
      query: query ?? this.query,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      minRating: minRating ?? this.minRating,
      sortOption: sortOption ?? this.sortOption,
    );
  }

  RangeValues? get priceRange {
    if (minPrice == null || maxPrice == null) return null;
    return RangeValues(minPrice!, maxPrice!);
  }

  @override
  List<Object?> get props => [
    status,
    products,
    errorMessage,
    query,
    minPrice,
    maxPrice,
    selectedCategory,
    minRating,
    sortOption,
  ];
}
