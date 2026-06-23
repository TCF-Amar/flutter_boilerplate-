// lib/core/widgets/app_text.dart
import 'package:flutter/material.dart';
import '../constants/app_text_styles.dart';

enum _AppTextType { standard, heading, caption, label }

class AppText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final bool? softWrap;
  final double? letterSpacing;
  final double? height;
  final _AppTextType _type;

  const AppText(
    this.text, {
    super.key,
    this.style,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.textAlign,
    this.overflow,
    this.softWrap,
    this.letterSpacing,
    this.height,
  }) : _type = _AppTextType.standard;

  const AppText.heading(
    this.text, {
    super.key,
    this.style,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.textAlign,
    this.overflow,
    this.softWrap,
    this.letterSpacing,
    this.height,
  }) : _type = _AppTextType.heading;

  const AppText.caption(
    this.text, {
    super.key,
    this.style,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.textAlign,
    this.overflow,
    this.softWrap,
    this.letterSpacing,
    this.height,
  }) : _type = _AppTextType.caption;

  const AppText.label(
    this.text, {
    super.key,
    this.style,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.textAlign,
    this.overflow,
    this.softWrap,
    this.letterSpacing,
    this.height,
  }) : _type = _AppTextType.label;

  @override
  Widget build(BuildContext context) {
    TextStyle baseStyle;
    switch (_type) {
      case _AppTextType.heading:
        baseStyle = style ?? AppTextStyles.headlineMedium;
        break;
      case _AppTextType.caption:
        baseStyle = style ?? AppTextStyles.caption;
        break;
      case _AppTextType.label:
        baseStyle = style ?? AppTextStyles.labelLarge;
        break;
      case _AppTextType.standard:
        baseStyle = style ?? AppTextStyles.bodyMedium;
        break;
    }

    final finalStyle = baseStyle.copyWith(
      color: color ?? baseStyle.color,
      fontSize: fontSize ?? baseStyle.fontSize,
      fontWeight: fontWeight ?? baseStyle.fontWeight,
      letterSpacing: letterSpacing ?? baseStyle.letterSpacing,
      height: height ?? baseStyle.height,
    );

    return Text(
      text,
      style: finalStyle,
      maxLines: maxLines,
      textAlign: textAlign,
      overflow: overflow,
      softWrap: softWrap,
    );
  }
}
