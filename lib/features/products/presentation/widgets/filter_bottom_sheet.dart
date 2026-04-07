import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/features/categories/data/static_categories.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/search_state.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class FilterBottomSheet extends StatefulWidget {
  final RangeValues? currentPriceRange;
  final String? currentCategory;
  final double? currentMinRating;
  final SearchSortOption currentSortOption;
  final Function({
    RangeValues? priceRange,
    String? category,
    double? minRating,
    required SearchSortOption sortOption,
  })
  onApply;

  const FilterBottomSheet({
    super.key,
    this.currentPriceRange,
    this.currentCategory,
    this.currentMinRating,
    required this.currentSortOption,
    required this.onApply,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late RangeValues _priceRange;
  String? _selectedCategory;
  double? _minRating;
  late SearchSortOption _sortOption;

  @override
  void initState() {
    super.initState();
    _priceRange =
        widget.currentPriceRange ?? const RangeValues(0, 1000); // Default Max
    _selectedCategory = widget.currentCategory;
    _minRating = widget.currentMinRating;
    _sortOption = widget.currentSortOption;
  }

  void _resetFilters() {
    setState(() {
      _priceRange = const RangeValues(0, 1000);
      _selectedCategory = null;
      _minRating = null;
      _sortOption = SearchSortOption.newest;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: ResponsiveHelper.padding(all: 20),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ResponsiveHelper.radius(20)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'filters.title'.tr(),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: ResponsiveHelper.fontSize(22),
                ),
              ),
              TextButton(
                onPressed: _resetFilters,
                child: Text(
                  'filters.reset'.tr(),
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: ResponsiveHelper.fontSize(14),
                  ),
                ),
              ),
            ],
          ),
          const Divider(),
          SizedBox(height: ResponsiveHelper.height(10)),

          Text(
            'filters.price_range'.tr(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: ResponsiveHelper.fontSize(18),
              fontWeight: FontWeight.w600,
            ),
          ),
          RangeSlider(
            values: _priceRange,
            min: 0,
            max: 1000,
            divisions: 20,
            labels: RangeLabels(
              '\$${_priceRange.start.round()}',
              '\$${_priceRange.end.round()}',
            ),
            onChanged: (values) {
              setState(() {
                _priceRange = values;
              });
            },
            activeColor: Theme.of(context).primaryColor,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '\$0',
                style: TextStyle(fontSize: ResponsiveHelper.fontSize(12)),
              ),
              Text(
                '\$1000+',
                style: TextStyle(fontSize: ResponsiveHelper.fontSize(12)),
              ),
            ],
          ),
          SizedBox(height: ResponsiveHelper.height(16)),

          Text(
            'filters.category'.tr(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: ResponsiveHelper.fontSize(18),
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(8)),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: appCategories.map((category) {
                final categoryName = category['name'] as String;
                final isSelected = _selectedCategory == categoryName;
                return Padding(
                  padding: EdgeInsets.only(right: ResponsiveHelper.width(8)),
                  child: ChoiceChip(
                    label: Text(
                      categoryName.tr(),
                      style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
                    ),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = selected ? categoryName : null;
                      });
                    },
                    selectedColor: Theme.of(
                      context,
                    ).primaryColor.withValues(alpha: 0.2),
                    padding: ResponsiveHelper.padding(all: 6),
                    labelStyle: TextStyle(
                      color: isSelected ? Theme.of(context).primaryColor : null,
                      fontWeight: isSelected ? FontWeight.bold : null,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(16)),

          Text(
            'filters.rating'.tr(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: ResponsiveHelper.fontSize(18),
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(8)),
          Row(
            children: List.generate(5, (index) {
              final rating = index + 1;
              final isSelected = (_minRating ?? 0) >= rating;
              return IconButton(
                onPressed: () {
                  setState(() {
                    _minRating = rating.toDouble();
                  });
                },
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.star,
                  color: isSelected ? Colors.amber : Colors.grey.shade300,
                  size: ResponsiveHelper.radius(30),
                ),
              );
            }),
          ),
          if (_minRating != null)
            Padding(
              padding: EdgeInsets.only(left: ResponsiveHelper.width(8)),
              child: Text(
                '${_minRating!.toInt()}+ Stars',
                style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
              ),
            ),
          SizedBox(height: ResponsiveHelper.height(16)),

          Text(
            'filters.sort_by'.tr(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: ResponsiveHelper.fontSize(18),
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(8)),
          Wrap(
            spacing: ResponsiveHelper.width(8),
            runSpacing: ResponsiveHelper.height(8),
            children: SearchSortOption.values.map((option) {
              String label = '';
              switch (option) {
                case SearchSortOption.priceLowToHigh:
                  label = 'filters.price_low_high'.tr();
                  break;
                case SearchSortOption.priceHighToLow:
                  label = 'filters.price_high_low'.tr();
                  break;
                case SearchSortOption.newest:
                  label = 'filters.newest'.tr();
                  break;
                case SearchSortOption.rating:
                  label = 'filters.top_rated'.tr();
                  break;
              }
              final isSelected = _sortOption == option;
              return ChoiceChip(
                label: Text(
                  label,
                  style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
                ),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _sortOption = option;
                    });
                  }
                },
                selectedColor: Theme.of(
                  context,
                ).primaryColor.withValues(alpha: 0.2),
                labelStyle: TextStyle(
                  color: isSelected ? Theme.of(context).primaryColor : null,
                  fontWeight: isSelected ? FontWeight.bold : null,
                ),
              );
            }).toList(),
          ),
          SizedBox(height: ResponsiveHelper.height(24)),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                widget.onApply(
                  priceRange: _priceRange,
                  category: _selectedCategory,
                  minRating: _minRating,
                  sortOption: _sortOption,
                );
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                padding: ResponsiveHelper.padding(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    ResponsiveHelper.radius(12),
                  ),
                ),
              ),
              child: Text(
                'filters.apply'.tr(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: ResponsiveHelper.fontSize(16),
                ),
              ),
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(16)),
        ],
      ),
    );
  }
}
