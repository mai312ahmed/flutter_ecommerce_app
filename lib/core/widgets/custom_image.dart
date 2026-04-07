import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shimmer/shimmer.dart';

enum ImageType { network, asset, svg, file }

class CustomImage extends StatelessWidget {
  final String path;
  final ImageType type;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color? color;
  final BorderRadius? borderRadius;
  final BoxShape shape;
  final Widget? placeholder;
  final Widget? errorWidget;

  const CustomImage({
    super.key,
    required this.path,
    this.type = ImageType.network,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.color,
    this.borderRadius,
    this.shape = BoxShape.rectangle,
    this.placeholder,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    if (borderRadius != null && shape == BoxShape.circle) {}

    final imageWidget = _ImageContent(
      path: path,
      type: type,
      width: width,
      height: height,
      fit: fit,
      color: color,
      placeholder: placeholder,
      errorWidget: errorWidget,
    );

    if (shape == BoxShape.circle) {
      return ClipOval(child: imageWidget);
    } else if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: imageWidget);
    }

    return imageWidget;
  }
}

class _ImageContent extends StatelessWidget {
  final String path;
  final ImageType type;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color? color;
  final Widget? placeholder;
  final Widget? errorWidget;

  const _ImageContent({
    required this.path,
    required this.type,
    this.width,
    this.height,
    required this.fit,
    this.color,
    this.placeholder,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case ImageType.network:
        return CachedNetworkImage(
          imageUrl: path,
          width: width,
          height: height,
          fit: fit,
          color: color,
          placeholder: (context, url) =>
              placeholder ?? _ImageShimmer(width: width, height: height),
          errorWidget: (context, url, error) =>
              errorWidget ?? _ImageError(width: width, height: height),
        );
      case ImageType.asset:
        return Image.asset(
          path,
          width: width,
          height: height,
          fit: fit,
          color: color,
          errorBuilder: (context, error, stackTrace) =>
              errorWidget ?? _ImageError(width: width, height: height),
        );
      case ImageType.svg:
        return SvgPicture.asset(
          path,
          width: width,
          height: height,
          fit: fit,
          colorFilter: color != null
              ? ColorFilter.mode(color!, BlendMode.srcIn)
              : null,
          placeholderBuilder: (context) =>
              placeholder ?? _ImageShimmer(width: width, height: height),
        );
      case ImageType.file:
        return Image.file(
          File(path),
          width: width,
          height: height,
          fit: fit,
          color: color,
          errorBuilder: (context, error, stackTrace) =>
              errorWidget ?? _ImageError(width: width, height: height),
        );
    }
  }
}

class _ImageShimmer extends StatelessWidget {
  final double? width;
  final double? height;

  const _ImageShimmer({this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Theme.of(context).disabledColor.withValues(alpha: 0.1),
      highlightColor: Theme.of(context).disabledColor.withValues(alpha: 0.05),
      child: Container(width: width, height: height, color: Colors.white),
    );
  }
}

class _ImageError extends StatelessWidget {
  final double? width;
  final double? height;

  const _ImageError({this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height ?? double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).disabledColor.withValues(alpha: 0.05),
      ),
      child: Icon(
        Icons.image_not_supported_outlined,
        size: (width != null && width! < 50) ? 20 : 32, // Adaptive size
        color: Theme.of(context).disabledColor.withValues(alpha: 0.3),
      ),
    );
  }
}
