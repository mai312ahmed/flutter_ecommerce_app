import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class ProductImageCarousel extends StatefulWidget {
  final List<String> images;
  final Object? heroTag;

  const ProductImageCarousel({super.key, required this.images, this.heroTag});

  @override
  State<ProductImageCarousel> createState() => _ProductImageCarouselState();
}

class _ProductImageCarouselState extends State<ProductImageCarousel> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final carouselHeight = (screenWidth * 0.85).clamp(250.0, 500.0);

    return Column(
      children: [
        SizedBox(
          height: carouselHeight,
          width: double.infinity,
          child: PageView.builder(
            itemCount: widget.images.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              Widget image = Container(
                width: double.infinity,
                color: Theme.of(context).cardColor,
                child: CachedNetworkImage(
                  imageUrl: widget.images[index],
                  fit: BoxFit.fill,
                  alignment: Alignment.topCenter, // ?????? ??????
                  placeholder: (context, url) =>
                      const CustomShimmer.rectangular(height: double.infinity),
                  errorWidget: (context, url, error) =>
                      const Center(child: Icon(Icons.error_outline)),
                ),
              );

              if (index == 0 && widget.heroTag != null) {
                return Hero(tag: widget.heroTag!, child: image);
              }
              return image;
            },
          ),
        ),
        if (widget.images.length > 1)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: widget.images.asMap().entries.map((entry) {
              return Container(
                width: ResponsiveHelper.width(8.0),
                height: ResponsiveHelper.width(8.0),
                margin: ResponsiveHelper.padding(
                  vertical: 8.0,
                  horizontal: 4.0,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.onSurface.withValues(
                    alpha: _currentIndex == entry.key ? 0.9 : 0.4,
                  ),
                ),
              );
            }).toList(),
          ),
      ],
    );
  }
}
