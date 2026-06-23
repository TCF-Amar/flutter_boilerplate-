// lib/core/widgets/app_container.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final double? width;
  final double? height;
  final double borderRadius;
  final Color? color;
  final List<BoxShadow>? shadow;
  final Border? border;
  final Gradient? gradient;
  final BoxShape shape;
  final Clip clipBehavior;
  final VoidCallback? onTap;

  const AppContainer({
    required this.child,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.borderRadius = 12,
    this.color,
    this.shadow,
    this.border,
    this.gradient,
    this.shape = BoxShape.rectangle,
    this.clipBehavior = Clip.antiAlias,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final finalColor = color ?? AppColors.cardBackground;
    final finalBorderRadius = shape == BoxShape.circle ? null : BorderRadius.circular(borderRadius);

    final finalShadow = shadow ??
        [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ];

    Widget current = Container(
      padding: padding,
      child: child,
    );

    if (onTap != null) {
      current = InkWell(
        onTap: onTap,
        borderRadius: finalBorderRadius,
        child: current,
      );
    }

    current = Ink(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: gradient == null ? finalColor : null,
        gradient: gradient,
        shape: shape,
        borderRadius: finalBorderRadius,
        border: border,
        boxShadow: finalShadow,
      ),
      child: current,
    );

    current = Material(
      color: Colors.transparent,
      type: MaterialType.transparency,
      clipBehavior: clipBehavior,
      borderRadius: finalBorderRadius,
      child: current,
    );

    if (margin != null) {
      current = Padding(
        padding: margin!,
        child: current,
      );
    }

    return current;
  }
}
