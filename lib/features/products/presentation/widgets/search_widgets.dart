import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../cubit/search_cubit.dart';
import '../cubit/search_state.dart';
import 'product_card.dart';
import 'search_shimmer.dart';

class SearchField extends StatefulWidget {
  const SearchField({super.key});

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  Timer? _debounce;
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<SearchCubit>().searchProducts(
        query,
        languageCode: context.locale.languageCode,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SearchCubit, SearchState>(
      listenWhen: (previous, current) =>
          previous.query != current.query && current.query.isNotEmpty,
      listener: (context, state) {
        if (_controller.text != state.query) {
          _controller.text = state.query;
          _controller.selection = TextSelection.fromPosition(
            TextPosition(offset: _controller.text.length),
          );
        }
      },
      child: TextField(
        controller: _controller,
        autofocus: true,
        decoration: InputDecoration(
          hintText: 'search.hint'.tr(),
          border: InputBorder.none,
          hintStyle: TextStyle(
            color: Colors.grey[400],
            fontSize: ResponsiveHelper.fontSize(16),
          ),
        ),
        style: TextStyle(fontSize: ResponsiveHelper.fontSize(16)),
        onChanged: _onSearchChanged,
        textInputAction: TextInputAction.search,
      ),
    );
  }
}

class SearchResults extends StatelessWidget {
  const SearchResults({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        if (state.status == SearchStatus.loading) {
          return const SearchShimmer();
        } else if (state.status == SearchStatus.failure) {
          return Center(
            child: Text(
              state.errorMessage ?? 'errors.general_error'.tr(),
              style: const TextStyle(color: Colors.red),
            ),
          );
        } else if (state.status == SearchStatus.empty) {
          return _buildEmptyState(
            context,
            Icons.search_off,
            'search.no_results'.tr(),
          );
        } else if (state.status == SearchStatus.success) {
          return _buildResultsGrid(context, state);
        } else {
          return _buildEmptyState(
            context,
            Icons.search,
            'search.start_typing'.tr(),
          );
        }
      },
    );
  }

  Widget _buildEmptyState(BuildContext context, IconData icon, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: Colors.grey),
          SizedBox(height: ResponsiveHelper.height(16)),
          Text(message, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }

  Widget _buildResultsGrid(BuildContext context, SearchState state) {
    return GridView.builder(
      padding: ResponsiveHelper.padding(all: 16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: ResponsiveHelper.isTablet(context) ? 4 : 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: ResponsiveHelper.width(16),
        mainAxisSpacing: ResponsiveHelper.height(16),
      ),
      itemCount: state.products.length,
      itemBuilder: (context, index) {
        final product = state.products[index];
        return ProductCard(
          product: product,
          onTap: () => Navigator.pushNamed(
            context,
            AppRouter.productDetails,
            arguments: product,
          ),
        );
      },
    );
  }
}
