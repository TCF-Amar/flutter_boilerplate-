// lib/core/widgets/app_image.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_constants.dart';

class AppImage extends StatelessWidget {
  final String imagePath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color? color;
  final String? placeholderAsset;
  final BorderRadius? borderRadius;

  const AppImage(
    this.imagePath, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.color,
    this.placeholderAsset,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    // Check if the path is an asset or a full URL
    final isAsset = imagePath.startsWith('assets/');
    final isFullNetwork =
        imagePath.startsWith('http://') || imagePath.startsWith('https://');

    // If it's not an asset and not a full network path, resolve it against the base URL
    String resolvedPath = imagePath;
    if (!isAsset && !isFullNetwork && imagePath.isNotEmpty) {
      const base = AppConstants.baseUrl;
      final separator =
          (base.endsWith('/') || imagePath.startsWith('/')) ? '' : '/';
      resolvedPath = '$base$separator$imagePath';
    }

    final isSvg = resolvedPath.toLowerCase().endsWith('.svg');
    final isNetwork = resolvedPath.startsWith('http://') ||
        resolvedPath.startsWith('https://');

    Widget imageWidget;

    if (isSvg) {
      if (isNetwork) {
        imageWidget = SvgPicture.network(
          resolvedPath,
          width: width,
          height: height,
          fit: fit,
          colorFilter:
              color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
          placeholderBuilder: placeholderAsset != null
              ? (context) => Image.asset(
                    placeholderAsset!,
                    width: width,
                    height: height,
                    fit: fit,
                  )
              : null,
        );
      } else {
        imageWidget = SvgPicture.asset(
          resolvedPath,
          width: width,
          height: height,
          fit: fit,
          colorFilter:
              color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
        );
      }
    } else {
      if (isNetwork) {
        imageWidget = Image.network(
          resolvedPath,
          width: width,
          height: height,
          fit: fit,
          color: color,
          errorBuilder: (context, error, stackTrace) {
            if (placeholderAsset != null) {
              return Image.asset(
                placeholderAsset!,
                width: width,
                height: height,
                fit: fit,
              );
            }
            return Icon(Icons.broken_image, size: width ?? 24);
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                      : null,
                ),
              ),
            );
          },
        );
      } else {
        imageWidget = Image.asset(
          resolvedPath,
          width: width,
          height: height,
          fit: fit,
          color: color,
          errorBuilder: (context, error, stackTrace) {
            if (placeholderAsset != null) {
              return Image.asset(
                placeholderAsset!,
                width: width,
                height: height,
                fit: fit,
              );
            }
            return Icon(Icons.broken_image, size: width ?? 24);
          },
        );
      }
    }

    if (borderRadius != null) {
      return ClipRRect(
        borderRadius: borderRadius!,
        child: imageWidget,
      );
    }

    return imageWidget;
  }
}
