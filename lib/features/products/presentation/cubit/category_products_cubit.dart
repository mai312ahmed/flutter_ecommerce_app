import 'package:equatable/equatable.dart';
import '../../../../core/cubit/base_cubit.dart';

part 'category_products_state.dart';

class CategoryProductsCubit extends BaseCubit<CategoryProductsState> {
  CategoryProductsCubit({int? initialIndex})
    : super(
        CategoryProductsState(
          selectedIndices: initialIndex != null && initialIndex != -1
              ? {initialIndex}
              : {},
        ),
      );

  void toggleCategory(int index, bool selected) {
    final newIndices = Set<int>.from(state.selectedIndices);
    if (selected) {
      newIndices.add(index);
    } else {
      newIndices.remove(index);
    }
    safeEmit(state.copyWith(selectedIndices: newIndices));
  }
}
