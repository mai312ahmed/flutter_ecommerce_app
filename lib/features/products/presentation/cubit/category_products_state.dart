part of 'category_products_cubit.dart';

class CategoryProductsState extends Equatable {
  final Set<int> selectedIndices;

  const CategoryProductsState({this.selectedIndices = const {}});

  CategoryProductsState copyWith({Set<int>? selectedIndices}) {
    return CategoryProductsState(
      selectedIndices: selectedIndices ?? this.selectedIndices,
    );
  }

  @override
  List<Object> get props => [selectedIndices];
}
