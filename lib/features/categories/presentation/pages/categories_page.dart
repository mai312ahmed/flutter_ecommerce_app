import 'package:flutter/material.dart';
import '../widgets/categories_view_body.dart';
import '../widgets/categories_shimmer.dart';

class CategoriesPage extends StatelessWidget {
  final int initialIndex;

  const CategoriesPage({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    return CategoriesView(initialIndex: initialIndex);
  }
}

class CategoriesView extends StatefulWidget {
  final int initialIndex;

  const CategoriesView({super.key, required this.initialIndex});

  @override
  State<CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoriesView> {
  late int _selectedIndex;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;

    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: _isLoading
            ? const CategoriesShimmer()
            : CategoriesViewBody(
                selectedIndex: _selectedIndex,
                onCategorySelected: (index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
              ),
      ),
    );
  }
}
