import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import 'custom_button.dart';

enum LoadingSize { small, medium, large }

class LoadingIndicator extends StatelessWidget {
  final LoadingSize size;
  final Color? color;
  final double? strokeWidth;

  const LoadingIndicator({
    super.key,
    this.size = LoadingSize.medium,
    this.color,
    this.strokeWidth,
  });

  @override
  Widget build(BuildContext context) {
    final double indicatorSize = _getSizeValue(size);
    final Color indicatorColor = color ?? AppColors.primary;
    final double indicatorStrokeWidth = strokeWidth ?? _getStrokeWidth(size);

    return SizedBox(
      width: indicatorSize,
      height: indicatorSize,
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(indicatorColor),
        strokeWidth: indicatorStrokeWidth,
      ),
    );
  }

  double _getSizeValue(LoadingSize size) {
    switch (size) {
      case LoadingSize.small:
        return AppDimensions.iconSizeSmall;
      case LoadingSize.medium:
        return AppDimensions.iconSizeMedium;
      case LoadingSize.large:
        return AppDimensions.iconSizeLarge;
    }
  }

  double _getStrokeWidth(LoadingSize size) {
    switch (size) {
      case LoadingSize.small:
        return 2.0;
      case LoadingSize.medium:
        return 3.0;
      case LoadingSize.large:
        return 4.0;
    }
  }
}

class LoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;
  final String? message;
  final Color backgroundColor;
  final Color indicatorColor;

  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.message,
    this.backgroundColor = Colors.black54,
    this.indicatorColor = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          ModalBarrier(
            color: backgroundColor,
            dismissible: false,
          ),
        if (isLoading)
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LoadingIndicator(
                  size: LoadingSize.large,
                  color: indicatorColor,
                ),
                if (message != null) ...[
                  const SizedBox(height: AppDimensions.spacingMedium),
                  Text(
                    message!,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class LoadingScreen extends StatelessWidget {
  final String? title;
  final String? message;
  final Color backgroundColor;

  const LoadingScreen({
    super.key,
    this.title,
    this.message,
    this.backgroundColor = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LoadingIndicator(size: LoadingSize.large),
            if (title != null) ...[
              const SizedBox(height: AppDimensions.spacingLarge),
              Text(
                title!,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (message != null) ...[
              SizedBox(height: AppDimensions.spacingMedium),
              Text(
                message!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.gray600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class LoadingButton extends StatelessWidget {
  final bool isLoading;
  final String text;
  final VoidCallback onPressed;
  final ButtonVariant variant;
  final bool disabled;
  final IconData? icon;
  final double? width;
  final double? height;

  const LoadingButton({
    super.key,
    required this.isLoading,
    required this.text,
    required this.onPressed,
    this.variant = ButtonVariant.primary,
    this.disabled = false,
    this.icon,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      text: isLoading ? '' : text,
      onPressed: isLoading ? () {} : onPressed,
      variant: variant,
      isLoading: isLoading,
      disabled: disabled,
      icon: icon,
      width: width,
      height: height,
    );
  }
}