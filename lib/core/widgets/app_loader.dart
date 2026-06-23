// lib/core/widgets/app_loader.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class AppLoader extends StatelessWidget {
  final double size;
  final Color? color;
  final double strokeWidth;
  final String? message;
  final bool _isFullScreen;

  const AppLoader({
    this.size = 24,
    this.color,
    this.strokeWidth = 2.5,
    super.key,
  })  : message = null,
        _isFullScreen = false;

  const AppLoader.fullScreen({
    this.message,
    super.key,
  })  : size = 48,
        color = null,
        strokeWidth = 4.0,
        _isFullScreen = true;

  @override
  Widget build(BuildContext context) {
    final finalColor = color ?? AppColors.primary;

    final loader = SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: AlwaysStoppedAnimation<Color>(finalColor),
      ),
    );

    if (_isFullScreen) {
      return Container(
        color: AppColors.overlay,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              loader,
              if (message != null) ...[
                const SizedBox(height: 16),
                Text(
                  message!,
                  style: AppTextStyles.bodyMedium.withColor(Colors.white),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      );
    }

    return loader;
  }

  static void show(BuildContext context, {String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.transparent,
      builder: (context) => PopScope(
        canPop: false,
        child: Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: EdgeInsets.zero,
          child: AppLoader.fullScreen(message: message),
        ),
      ),
    );
  }

  static void hide(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }
}
