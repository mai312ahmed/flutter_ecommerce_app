import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_app_bar.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/product_cubit.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/products_view_body.dart';

class ProductsPage extends StatelessWidget {
  final List<Widget>? headerSlivers;
  final bool showAppBar;

  const ProductsPage({super.key, this.headerSlivers, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return ProductsView(headerSlivers: headerSlivers, showAppBar: showAppBar);
  }
}

class ProductsView extends StatefulWidget {
  final List<Widget>? headerSlivers;
  final bool showAppBar;

  const ProductsView({super.key, this.headerSlivers, this.showAppBar = true});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> {
  String? _currentLanguageCode;

  @override
  void initState() {
    super.initState();
    if (widget.headerSlivers != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<ProductCubit>().setHeaderSlivers(widget.headerSlivers!);
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newLanguageCode = context.locale.languageCode;
    final cubit = context.read<ProductCubit>();

    if (_currentLanguageCode != newLanguageCode) {
      _currentLanguageCode = newLanguageCode;
      if (cubit.state.status == ProductStatus.initial ||
          cubit.state.products.isEmpty) {
        cubit.loadProducts(languageCode: newLanguageCode);
        cubit.loadCategories();
      }
    }
  }

  @override
  void didUpdateWidget(covariant ProductsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.headerSlivers != oldWidget.headerSlivers &&
        widget.headerSlivers != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<ProductCubit>().setHeaderSlivers(widget.headerSlivers!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.showAppBar
          ? CustomAppBar(
              title: 'nav.products'.tr(),
              actions: [
                BlocBuilder<CartCubit, CartState>(
                  builder: (context, state) {
                    return const SizedBox.shrink();
                  },
                ),
              ],
            )
          : null,
      body: const ProductsViewBody(),
    );
  }
}
