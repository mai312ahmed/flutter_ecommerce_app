import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/widgets/fade_in_widget.dart';

class SubcategoryCard extends StatelessWidget {
  final dynamic subcategory;
  final int index;
  final String parentCategoryName;
  final List subcategories;

  const SubcategoryCard({
    super.key,
    required this.subcategory,
    required this.index,
    required this.parentCategoryName,
    required this.subcategories,
  });

  @override
  Widget build(BuildContext context) {
    final colorsExtension = Theme.of(context).extension<AppColorsExtension>();
    return FadeInWidget(
      delay: Duration(milliseconds: 50 * index),
      child: Card(
        elevation: 0,
        color: Theme.of(context).cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Navigator.of(context).pushNamed(
              AppRouter.categoryProducts,
              arguments: {
                'parentCategoryName': parentCategoryName,
                'subcategories': subcategories,
                'initialSubcategoryIndex': index,
              },
            );
          },
          child: Padding(
            padding: ResponsiveHelper.padding(
              vertical: 10,
              min: 5,
              max: 10,
              horizontal: 8,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: ResponsiveHelper.padding(all: 12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: (colorsExtension?.shadow ?? Colors.black)
                            .withValues(alpha: 0.05),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    subcategory['icon'] as IconData,
                    color: Theme.of(context).primaryColor,
                    size: ResponsiveHelper.radius(24),
                  ),
                ),
                SizedBox(height: ResponsiveHelper.height(8)),
                Text(
                  (subcategory['name'] as String).tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: ResponsiveHelper.fontSize(13, min: 11, max: 15),
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
