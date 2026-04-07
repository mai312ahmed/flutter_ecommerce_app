import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class ProductSpecifications extends StatelessWidget {
  final Product product;

  const ProductSpecifications({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final locale = context.locale.languageCode;
    final specs = product.localizedSpecs(locale);
    if (specs == null || specs.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'product_details.specifications'.tr(),
              style: TextStyle(
                fontSize: ResponsiveHelper.fontSize(16),
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.titleMedium?.color,
              ),
            ),
            if (_hasSizeGuide(product.category))
              TextButton.icon(
                onPressed: () => _showSizeGuide(context),
                icon: Icon(Icons.straighten, size: ResponsiveHelper.radius(18)),
                label: Text(
                  'product_details.size_guide'.tr(),
                  style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
                ),
              ),
          ],
        ),
        SizedBox(height: ResponsiveHelper.height(12)),
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
            border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
          ),
          child: Column(
            children: specs.entries.map((entry) {
              final isLast = entry.key == specs.keys.last;
              return Column(
                children: [
                  Padding(
                    padding: ResponsiveHelper.padding(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            _getLocalizedKey(entry.key),
                            style: TextStyle(
                              color: Theme.of(
                                context,
                              ).textTheme.bodySmall?.color,
                              fontWeight: FontWeight.w500,
                              fontSize: ResponsiveHelper.fontSize(14),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Text(
                            entry.value.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: ResponsiveHelper.fontSize(14),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!isLast)
                    Divider(
                      height: ResponsiveHelper.height(1),
                      indent: ResponsiveHelper.width(16),
                      endIndent: ResponsiveHelper.width(16),
                      color: Colors.grey.withValues(alpha: 0.1),
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  String _getLocalizedKey(String key) {
    final map = {
      'Warranty': 'spec_warranty',
      'Origin': 'spec_origin',
      'Color': 'spec_color',
      'Battery': 'spec_battery',
      'Material': 'spec_material',
      'Fit': 'spec_fit',
      'Care': 'spec_care',
      'Brand': 'spec_brand',
      'Condition': 'spec_condition',
      'stock': 'spec_stock',
      'isFeatured': 'spec_is_featured',
      'discountPrice': 'spec_discount_price',
      'categoryId': 'spec_category_id',
    };

    final trKey = map[key];
    if (trKey != null) {
      return trKey.tr();
    }
    return key;
  }

  bool _hasSizeGuide(String category) {
    const clothingCategories = [
      'categories.mens_fashion',
      'categories.womens_fashion',
      'categories.kids_fashion',
      'categories.shoes',
      'subcategories.shoes',
      'subcategories.t_shirts',
      'subcategories.jeans',
      'subcategories.dresses',
    ];
    return clothingCategories.any(
      (c) => category == c || category.endsWith(c.split('.').last),
    );
  }

  void _showSizeGuide(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ResponsiveHelper.radius(20)),
        ),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          padding: ResponsiveHelper.padding(all: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: ResponsiveHelper.width(40),
                  height: ResponsiveHelper.height(4),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(
                      ResponsiveHelper.radius(2),
                    ),
                  ),
                ),
              ),
              SizedBox(height: ResponsiveHelper.height(24)),
              Text(
                'product_details.size_guide'.tr(),
                style: TextStyle(
                  fontSize: ResponsiveHelper.fontSize(20),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ResponsiveHelper.height(24)),

              Table(
                border: TableBorder.all(
                  color: Colors.grey.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(
                    ResponsiveHelper.radius(8),
                  ),
                ),
                children: [
                  TableRow(
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).primaryColor.withValues(alpha: 0.1),
                    ),
                    children: [
                      _buildTableCell('Size', isHeader: true),
                      _buildTableCell('Chest (cm)', isHeader: true),
                      _buildTableCell('Waist (cm)', isHeader: true),
                      _buildTableCell('Hips (cm)', isHeader: true),
                    ],
                  ),
                  _buildTableRow('S', '86-91', '71-76', '86-91'),
                  _buildTableRow('M', '97-102', '81-86', '97-102'),
                  _buildTableRow('L', '107-112', '91-97', '107-112'),
                  _buildTableRow('XL', '117-122', '102-107', '117-122'),
                ],
              ),
              SizedBox(height: ResponsiveHelper.height(24)),
              Text(
                'product_details.how_to_measure'.tr(),
                style: TextStyle(
                  fontSize: ResponsiveHelper.fontSize(16),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ResponsiveHelper.height(8)),
              Text(
                '1. Chest: Measure around the fullest part of the chest.\n2. Waist: Measure around the natural waistline.\n3. Hips: Measure around the fullest part of the hips.',
                style: TextStyle(
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                  height: 1.5,
                  fontSize: ResponsiveHelper.fontSize(14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  TableRow _buildTableRow(String col1, String col2, String col3, String col4) {
    return TableRow(
      children: [
        _buildTableCell(col1),
        _buildTableCell(col2),
        _buildTableCell(col3),
        _buildTableCell(col4),
      ],
    );
  }

  Widget _buildTableCell(String text, {bool isHeader = false}) {
    return Padding(
      padding: ResponsiveHelper.padding(all: 12),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: ResponsiveHelper.fontSize(12),
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
