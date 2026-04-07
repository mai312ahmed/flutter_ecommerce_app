part of 'product_cubit.dart';

enum ProductStatus { initial, loading, loadingSingle, loaded, error }

class ProductState extends Equatable {
  final ProductStatus status;
  final ProductStatus categoryStatus;
  final List<Product> products;
  final List<String> categories;
  final String? errorMessage;
  final String? selectedCategory;
  final bool hasReachedMax;
  final int currentPage;
  final List<Widget>? headerSlivers;

  const ProductState({
    this.status = ProductStatus.initial,
    this.categoryStatus = ProductStatus.initial,
    this.products = const [],
    this.categories = const [],
    this.errorMessage,
    this.selectedCategory,
    this.hasReachedMax = false,
    this.currentPage = 1,
    this.headerSlivers,
  });

  ProductState copyWith({
    ProductStatus? status,
    ProductStatus? categoryStatus,
    List<Product>? products,
    List<String>? categories,
    String? errorMessage,
    String? selectedCategory,
    bool? hasReachedMax,
    int? currentPage,
    List<Widget>? headerSlivers,
  }) {
    return ProductState(
      status: status ?? this.status,
      categoryStatus: categoryStatus ?? this.categoryStatus,
      products: products ?? this.products,
      categories: categories ?? this.categories,
      errorMessage: errorMessage,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
      headerSlivers: headerSlivers ?? this.headerSlivers,
    );
  }

  @override
  List<Object?> get props => [
    status,
    categoryStatus,
    products,
    categories,
    errorMessage,
    selectedCategory,
    hasReachedMax,
    currentPage,
    headerSlivers,
  ];
}
