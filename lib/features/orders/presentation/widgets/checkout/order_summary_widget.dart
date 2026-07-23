import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';

class OrderSummaryWidget extends StatefulWidget {
  final List<CartItem> selectedItems;
  final double subtotal;
  final double shipping;
  final double total;
  final double discount;
  final String? appliedCouponCode;

  const OrderSummaryWidget({
    super.key,
    required this.selectedItems,
    required this.subtotal,
    required this.shipping,
    required this.total,
    required this.discount,
    this.appliedCouponCode,
  });

  @override
  State<OrderSummaryWidget> createState() => _OrderSummaryWidgetState();
}

class _OrderSummaryWidgetState extends State<OrderSummaryWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.05),
            blurRadius: ResponsiveHelper.width(10),
            offset: Offset(0, ResponsiveHelper.height(4)),
          ),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(ResponsiveHelper.radius(12)),
            ),
            child: Padding(
              padding: ResponsiveHelper.padding(all: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'checkout.order_summary'.tr(),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontSize: ResponsiveHelper.fontSize(16),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: theme.primaryColor,
                    size: ResponsiveHelper.width(24),
                  ),
                ],
              ),
            ),
          ),

          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: _isExpanded
                ? Padding(
                    padding: ResponsiveHelper.padding(
                      horizontal: 16,
                      bottom: 16,
                    ),
                    child: Column(
                      children: [
                        const Divider(),
                        SizedBox(height: ResponsiveHelper.height(16)),
                        ...widget.selectedItems.map((item) {
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: ResponsiveHelper.height(12),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: ResponsiveHelper.width(24),
                                  height: ResponsiveHelper.width(24),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: theme.primaryColor.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(
                                      ResponsiveHelper.radius(4),
                                    ),
                                  ),
                                  child: Text(
                                    '${item.quantity}x',
                                    style: TextStyle(
                                      fontSize: ResponsiveHelper.fontSize(12),
                                      fontWeight: FontWeight.bold,
                                      color: theme.primaryColor,
                                    ),
                                  ),
                                ),
                                SizedBox(width: ResponsiveHelper.width(12)),
                                Expanded(
                                  child: Text(
                                    item.product.localizedTitle(
                                      context.locale.languageCode,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: ResponsiveHelper.fontSize(14),
                                    ),
                                  ),
                                ),
                                Text(
                                  '\$${item.totalPrice.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontSize: ResponsiveHelper.fontSize(14),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        Divider(height: ResponsiveHelper.height(24)),

                        _buildSummaryRow(
                          'cart.subtotal'.tr(),
                          '\$${widget.subtotal.toStringAsFixed(2)}',
                        ),
                        SizedBox(height: ResponsiveHelper.height(8)),

                        _buildSummaryRow(
                          'cart.shipping'.tr(),
                          widget.shipping == 0
                              ? 'cart.free'.tr()
                              : '\$${widget.shipping.toStringAsFixed(2)}',
                          valueColor: widget.shipping == 0
                              ? (colorsExtension?.success ?? Colors.green)
                              : theme.textTheme.bodyLarge?.color,
                          isBold: widget.shipping == 0,
                        ),

                        if (widget.discount > 0) ...[
                          SizedBox(height: ResponsiveHelper.height(8)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'cart.coupon_code'.tr(),
                                    style: TextStyle(
                                      color: colorsExtension?.success ?? Colors.green,
                                      fontSize: ResponsiveHelper.fontSize(14),
                                    ),
                                  ),
                                  if (widget.appliedCouponCode != null)
                                    Text(
                                      ' (${widget.appliedCouponCode})',
                                      style: TextStyle(
                                        color: colorsExtension?.success ?? Colors.green,
                                        fontSize: ResponsiveHelper.fontSize(12),
                                      ),
                                    ),
                                ],
                               ),
                              Text(
                                '-\$${widget.discount.toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: colorsExtension?.success ?? Colors.green,
                                  fontWeight: FontWeight.bold,
                                  fontSize: ResponsiveHelper.fontSize(14),
                                ),
                              ),
                            ],
                          ),
                        ],
                        SizedBox(height: ResponsiveHelper.height(8)),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),

          Padding(
            padding: ResponsiveHelper.padding(horizontal: 16, bottom: 16),
            child: Column(
              children: [
                if (!_isExpanded) const Divider(),
                if (!_isExpanded) SizedBox(height: ResponsiveHelper.height(16)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'checkout.total_amount'.tr(),
                      style: TextStyle(
                        fontSize: ResponsiveHelper.fontSize(16),
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                    if (widget.discount > 0)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '\$${(widget.subtotal + widget.shipping).toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: ResponsiveHelper.fontSize(12),
                              color: theme.hintColor,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          Text(
                            '\$${widget.total.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: ResponsiveHelper.fontSize(18),
                              fontWeight: FontWeight.bold,
                              color: theme.primaryColor,
                            ),
                          ),
                        ],
                      )
                    else
                      Text(
                        '\$${widget.total.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: ResponsiveHelper.fontSize(18),
                          fontWeight: FontWeight.bold,
                          color: theme.primaryColor,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    String title,
    String value, {
    Color? valueColor,
    bool isBold = false,
  }) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: theme.hintColor,
            fontSize: ResponsiveHelper.fontSize(14),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? theme.textTheme.bodyLarge?.color,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: ResponsiveHelper.fontSize(14),
          ),
        ),
      ],
    );
  }
}
