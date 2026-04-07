import '../../../../core/cubit/base_cubit.dart';
import '../../domain/usecases/search_products_usecase.dart';
import '../../domain/entities/product.dart';
import 'search_state.dart';

class SearchCubit extends BaseCubit<SearchState> {
  final SearchProductsUseCase _searchProductsUseCase;

  SearchCubit(this._searchProductsUseCase) : super(const SearchState());

  Future<void> searchProducts(String query, {String? languageCode}) async {
    if (query.trim().isEmpty) {
      safeEmit(const SearchState());
      return;
    }

    safeEmit(state.copyWith(status: SearchStatus.loading, query: query));

    final result = await _searchProductsUseCase(
      SearchProductsParams(query: query, languageCode: languageCode),
    );

    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: SearchStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (products) {
        final filteredProducts = _applyFilters(products);
        final sortedAndFiltered = _applySort(filteredProducts);

        if (sortedAndFiltered.isEmpty) {
          safeEmit(state.copyWith(status: SearchStatus.empty, products: []));
        } else {
          safeEmit(
            state.copyWith(
              status: SearchStatus.success,
              products: sortedAndFiltered,
            ),
          );
        }
      },
    );
  }

  void updateFilters({
    double? minPrice,
    double? maxPrice,
    String? category,
    double? minRating,
  }) {
    safeEmit(
      state.copyWith(
        minPrice: minPrice,
        maxPrice: maxPrice,
        selectedCategory: category,
        minRating: minRating,
      ),
    );

    if (state.query.isNotEmpty) {
      searchProducts(state.query);
    }
  }

  void updateSortOption(SearchSortOption option) {
    safeEmit(state.copyWith(sortOption: option));
    if (state.products.isNotEmpty) {
      final sortedProducts = _applySort(state.products);
      safeEmit(
        state.copyWith(products: sortedProducts, status: SearchStatus.success),
      );
    }
  }

  List<Product> _applyFilters(List<Product> products) {
    return products.where((product) {
      bool matchesCategory = true;
      if (state.selectedCategory != null && state.selectedCategory != 'All') {
        final categoryId = state.selectedCategory!.split('.').last;
        matchesCategory =
            product.category.toLowerCase() == categoryId.toLowerCase() ||
            product.category == state.selectedCategory;
      }

      bool matchesPrice = true;
      if (state.minPrice != null && state.maxPrice != null) {
        matchesPrice =
            product.price >= state.minPrice! &&
            product.price <= state.maxPrice!;
      }

      bool matchesRating = true;
      if (state.minRating != null) {
        matchesRating = product.rating.rate >= state.minRating!;
      }

      return matchesCategory && matchesPrice && matchesRating;
    }).toList();
  }

  List<Product> _applySort(List<Product> products) {
    final List<Product> sortedList = List.from(products);
    switch (state.sortOption) {
      case SearchSortOption.priceLowToHigh:
        sortedList.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SearchSortOption.priceHighToLow:
        sortedList.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SearchSortOption.rating:
        sortedList.sort((a, b) => b.rating.rate.compareTo(a.rating.rate));
        break;
      case SearchSortOption.newest:
        sortedList.sort((a, b) => b.id.compareTo(a.id));
        break;
    }
    return sortedList;
  }

  void clearSearch() {
    safeEmit(const SearchState());
  }
}
