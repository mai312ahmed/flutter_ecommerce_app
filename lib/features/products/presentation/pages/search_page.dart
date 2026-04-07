import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/search_cubit.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/search_state.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../widgets/search_widgets.dart';
import '../widgets/search_view_body.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SearchCubit>(),
      child: const SearchView(),
    );
  }
}

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const SearchField(),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.tune),
              onPressed: () => _showFilter(context),
            ),
          ),
        ],
      ),
      body: BlocListener<SearchCubit, SearchState>(
        listener: (context, state) {
          // Add search specific listening logic if needed
        },
        child: const SearchViewBody(),
      ),
    );
  }

  void _showFilter(BuildContext context) {
    final cubit = context.read<SearchCubit>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => FilterBottomSheet(
        currentPriceRange: cubit.state.priceRange,
        currentCategory: cubit.state.selectedCategory,
        currentMinRating: cubit.state.minRating,
        currentSortOption: cubit.state.sortOption,
        onApply: ({priceRange, category, minRating, required sortOption}) {
          cubit.updateFilters(
            minPrice: priceRange?.start,
            maxPrice: priceRange?.end,
            category: category,
            minRating: minRating,
          );
          cubit.updateSortOption(sortOption);
        },
      ),
    );
  }
}
