import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_ecommerce_app/core/widgets/fade_in_widget.dart';

import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../../domain/entities/banner.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/router/app_router.dart';
import '../../../categories/data/static_categories.dart';

class HomeBanners extends StatefulWidget {
  const HomeBanners({super.key});
  @override
  State<HomeBanners> createState() => _HomeBannersState();
}

class _HomeBannersState extends State<HomeBanners> {
  final PageController _pageController = PageController(
    viewportFraction: 0.8,
    initialPage: 1000,
  );
  double _currentPage = 1000.0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!;
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAutoPlay();
    });
  }

  void _startAutoPlay() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_pageController.hasClients) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 800),
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    double screenWidth = MediaQuery.of(context).size.width;

    double horizontalMargin = ResponsiveHelper.width(16) * 2;
    double availableWidth = screenWidth - horizontalMargin;

    if (availableWidth > 800) availableWidth = 800;

    double aspectRatio = 2.2;
    double cardHeight = availableWidth / aspectRatio;

    double totalHeight = cardHeight / 0.8;

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.isLoadingBanners) {
          return SizedBox(
            height: totalHeight,
            child: PageView.builder(
              controller: PageController(viewportFraction: 0.8),
              itemCount: 3,
              itemBuilder: (context, index) {
                return Transform.scale(
                  scale: 0.9,
                  child: Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: ResponsiveHelper.width(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        ResponsiveHelper.radius(20),
                      ),
                      child: const CustomShimmer.rectangular(height: 240),
                    ),
                  ),
                );
              },
            ),
          );
        }

        final banners = state.banners;
        if (banners.isEmpty) return const SizedBox.shrink();

        return FadeInWidget(
          duration: const Duration(milliseconds: 800),
          child: SizedBox(
            height: totalHeight,
            child: PageView.builder(
              controller: _pageController,
              scrollDirection: Axis.vertical,
              itemBuilder: (context, i) {
                int index = i % banners.length;
                final banner = banners[index];

                double difference = i - _currentPage;
                final double scale = (1.0 - (difference.abs() * 0.2)).clamp(
                  0.0,
                  1.0,
                );
                final double opacity = (1.0 - (difference.abs() * 0.3)).clamp(
                  0.0,
                  1.0,
                );
                final double translationY =
                    difference * ResponsiveHelper.height(30.0);

                return Transform.translate(
                  offset: Offset(0, translationY),
                  child: Transform.scale(
                    scale: scale,
                    child: Opacity(
                      opacity: opacity,
                      child: GestureDetector(
                        onTap: () async {
                          switch (banner.targetType) {
                            case BannerTargetType.product:
                              _handleProductNavigation(
                                context,
                                banner.targetValue,
                              );
                              break;
                            case BannerTargetType.category:
                              _handleCategoryNavigation(
                                context,
                                banner.targetValue,
                              );
                              break;
                            case BannerTargetType.externalLink:
                              final url = Uri.tryParse(banner.targetValue);
                              if (url != null) {
                                try {
                                  await launchUrl(
                                    url,
                                    mode: LaunchMode.externalApplication,
                                  );
                                } catch (e) {
                                  debugPrint('Could not launch $url');
                                }
                              }
                              break;
                            case BannerTargetType.infoOnly:
                            default:
                              break; // Do nothing
                          }
                        },
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 800),
                            child: Container(
                              margin: EdgeInsets.symmetric(
                                horizontal: ResponsiveHelper.width(16),
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  ResponsiveHelper.radius(20),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: (colorsExtension?.shadow ?? Colors.black)
                                        .withValues(alpha: 0.2),
                                    blurRadius: ResponsiveHelper.radius(10),
                                    offset: Offset(
                                      0,
                                      ResponsiveHelper.height(6),
                                    ),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  ResponsiveHelper.radius(20),
                                ),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    CachedNetworkImage(
                                      imageUrl: banner.imageUrl,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) =>
                                          const CustomShimmer.rectangular(
                                            height: 240,
                                          ),
                                      errorWidget: (context, url, error) {
                                        return Container(
                                          color: theme.colorScheme.surfaceContainer,
                                          child: Center(
                                            child: Icon(
                                              Icons.broken_image,
                                              color: theme.colorScheme.onSurfaceVariant,
                                              size: ResponsiveHelper.radius(40),
                                            ),
                                          ),
                                        );
                                      },
                                    ),

                                    Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.transparent,
                                            Colors.black.withValues(alpha: 0.7),
                                          ],
                                          stops: const [0.6, 1.0],
                                        ),
                                      ),
                                    ),

                                    Padding(
                                      padding: ResponsiveHelper.padding(
                                        all: 16.0,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          SizedBox(
                                            height: ResponsiveHelper.height(4),
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                'common.shop_now'.tr(),
                                                style: TextStyle(
                                                  color: Colors.white
                                                      .withValues(alpha: 0.9),
                                                  fontSize:
                                                      ResponsiveHelper.fontSize(
                                                        14,
                                                        min: 12,
                                                      ),
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              SizedBox(
                                                width: ResponsiveHelper.width(
                                                  4,
                                                ),
                                              ),
                                              Icon(
                                                Icons.arrow_forward_rounded,
                                                color: Colors.white.withValues(
                                                  alpha: 0.9,
                                                ),
                                                size: ResponsiveHelper.radius(
                                                  16,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _handleProductNavigation(BuildContext context, String productIdStr) {
    final productId = int.tryParse(productIdStr);
    if (productId == null) return;

    Navigator.pushNamed(
      context,
      AppRouter.productDetails,
      arguments: productId,
    );
  }

  void _handleCategoryNavigation(BuildContext context, String categoryKey) {
    // Map internal keys if needed (dashboard sends simple keys like 'electronics')
    String fullKey = categoryKey;
    if (!categoryKey.startsWith('categories.')) {
      if (categoryKey == 'jewelery') {
        fullKey = 'categories.jewelry';
      } else if (categoryKey == 'electronics') {
        fullKey = 'categories.electronics';
      } else if (categoryKey == "men's clothing") {
        fullKey = 'categories.mens_fashion';
      } else if (categoryKey == "women's clothing") {
        fullKey = 'categories.womens_fashion';
      } else {
        fullKey = 'categories.$categoryKey';
      }
    }

    // Find index in appCategories
    int index = -1;
    for (int i = 0; i < appCategories.length; i++) {
      if (appCategories[i]['name'] == fullKey) {
        index = i;
        break;
      }
    }

    if (index != -1) {
      Navigator.pushNamed(context, AppRouter.categories, arguments: index);
    }
  }
}
