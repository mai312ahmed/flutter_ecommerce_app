import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/home/presentation/widgets/skeletons/coupon_skeleton.dart';
import 'package:flutter_ecommerce_app/features/coupons/presentation/cubit/coupon_cubit.dart';
import 'package:flutter_ecommerce_app/core/widgets/fade_in_widget.dart';
import 'package:easy_localization/easy_localization.dart';

class HomeCoupons extends StatelessWidget {
  const HomeCoupons({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<CouponCubit, CouponState>(
        builder: (context, state) {
          if (state.status == CouponStatus.loading ||
              state.status == CouponStatus.initial) {
            return Container(
              height: ResponsiveHelper.height(65),
              margin: const EdgeInsets.only(bottom: 16),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemCount: 3,
                itemBuilder: (context, index) => const CouponSkeleton(),
                separatorBuilder: (context, index) =>
                    SizedBox(width: ResponsiveHelper.width(12)),
              ),
            );
          }

          if (state.status == CouponStatus.error) {
            return const SizedBox.shrink();
          }

          if (state.status == CouponStatus.loaded) {
            final coupons = state.coupons;
            if (coupons.isEmpty) {
              return const SizedBox.shrink();
            }
            final isRtl = Directionality.of(context) == ui.TextDirection.rtl;
            final sideWidth = ResponsiveHelper.width(50);

            return FadeInWidget(
              delay: const Duration(milliseconds: 400),
              child: Container(
                height: ResponsiveHelper.height(65),
                margin: const EdgeInsets.only(bottom: 2),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  itemCount: coupons.length,
                  separatorBuilder: (context, index) =>
                      SizedBox(width: ResponsiveHelper.width(12)),
                  itemBuilder: (context, index) {
                    final coupon = coupons[index];
                    return Container(
                      constraints: BoxConstraints(
                        minWidth: ResponsiveHelper.width(160),
                        maxWidth: ResponsiveHelper.width(280),
                      ),
                      child: ClipPath(
                        clipper: TicketClipper(
                          rightSide: isRtl,
                          notchPosition: sideWidth,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(
                              ResponsiveHelper.radius(10),
                            ),
                            border: Border.all(
                              color: Theme.of(
                                context,
                              ).dividerColor.withValues(alpha: 0.1),
                              width: 1,
                            ),
                          ),
                          child: Stack(
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    width: sideWidth,
                                    child: Center(
                                      child: Icon(
                                        Icons.percent,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                        size: ResponsiveHelper.radius(20),
                                      ),
                                    ),
                                  ),
                                  Flexible(
                                    child: Padding(
                                      padding: EdgeInsets.fromLTRB(
                                        ResponsiveHelper.width(16),
                                        ResponsiveHelper.height(4),
                                        ResponsiveHelper.width(12),
                                        ResponsiveHelper.height(4),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                coupon.discount.startsWith(
                                                      'coupons.',
                                                    )
                                                    ? coupon.discount.tr()
                                                    : 'coupons.off'.tr(
                                                        args: [
                                                          coupon.discount
                                                              .replaceAll(
                                                                '%',
                                                                '',
                                                              ),
                                                        ],
                                                      ),
                                                style: TextStyle(
                                                  color: Theme.of(
                                                    context,
                                                  ).textTheme.titleLarge?.color,
                                                  fontWeight: FontWeight.w900,
                                                  fontSize:
                                                      ResponsiveHelper.fontSize(
                                                        13,
                                                      ),
                                                ),
                                              ),
                                              SizedBox(
                                                width: ResponsiveHelper.width(
                                                  8,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: ResponsiveHelper.height(2),
                                          ),
                                          Text(
                                            coupon.description.tr(),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: Theme.of(
                                                context,
                                              ).textTheme.bodySmall?.color,
                                              fontSize:
                                                  ResponsiveHelper.fontSize(10),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Positioned(
                                top: 0,
                                bottom: 0,
                                left: isRtl ? null : sideWidth,
                                right: isRtl ? sideWidth : null,
                                child: CustomPaint(
                                  size: const Size(1, double.infinity),
                                  painter: DashedLinePainter(
                                    color: Theme.of(context).dividerColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class TicketClipper extends CustomClipper<Path> {
  final bool rightSide;
  final double notchPosition;

  TicketClipper({this.rightSide = false, required this.notchPosition});

  @override
  Path getClip(Size size) {
    final double notchPos = rightSide
        ? size.width - notchPosition
        : notchPosition;
    final double notchRadius = ResponsiveHelper.radius(5);

    Path path = Path();
    path.moveTo(0, 0);
    path.lineTo(notchPos - notchRadius, 0);
    path.arcToPoint(
      Offset(notchPos + notchRadius, 0),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(notchPos + notchRadius, size.height);
    path.arcToPoint(
      Offset(notchPos - notchRadius, size.height),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant TicketClipper oldClipper) =>
      oldClipper.rightSide != rightSide ||
      oldClipper.notchPosition != notchPosition;
}

class DashedLinePainter extends CustomPainter {
  final Color color;

  DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    double dashWidth = 3, dashSpace = 3, startY = 4;
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;

    while (startY < size.height - 4) {
      canvas.drawLine(Offset(0, startY), Offset(0, startY + dashWidth), paint);
      startY += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
