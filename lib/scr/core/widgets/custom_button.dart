import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

enum ButtonVariant { primary, secondary, outline, danger, success }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonVariant variant;
  final bool isLoading;
  final bool disabled;
  final IconData? icon;
  final double? width;
  final double? height;
  final EdgeInsets? padding;
  final double borderRadius;
  final TextStyle? textStyle;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.variant = ButtonVariant.primary,
    this.isLoading = false,
    this.disabled = false,
    this.icon,
    this.width,
    this.height,
    this.padding,
    this.borderRadius = AppDimensions.borderRadiusMedium,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = !disabled && !isLoading;

    return SizedBox(
      width: width,
      height: height ?? AppDimensions.buttonHeight,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          padding: padding ?? const EdgeInsets.symmetric(
            horizontal: AppDimensions.spacingLarge,
            vertical: AppDimensions.spacingMedium,
          ),
          backgroundColor: _getBackgroundColor(context, isEnabled),
          foregroundColor: _getForegroundColor(context, isEnabled),
          side: _getBorderSide(context, isEnabled),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          elevation: 0,
          disabledBackgroundColor: _getDisabledBackgroundColor(context),
          disabledForegroundColor: _getDisabledForegroundColor(context),
        ),
        child: isLoading
            ? SizedBox(
          width: AppDimensions.iconSizeSmall,
          height: AppDimensions.iconSizeSmall,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              _getLoaderColor(context),
            ),
          ),
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: AppDimensions.iconSizeMedium,
              ),
              const SizedBox(width: AppDimensions.spacingSmall),
            ],
            Text(
              text,
              style: textStyle ?? Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: _getTextColor(context, isEnabled),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Color _getBackgroundColor(BuildContext context, bool isEnabled) {
    if (!isEnabled) return AppColors.gray300;

    switch (variant) {
      case ButtonVariant.primary:
        return AppColors.primary;
      case ButtonVariant.secondary:
        return AppColors.secondary;
      case ButtonVariant.outline:
        return Colors.transparent;
      case ButtonVariant.danger:
        return AppColors.error;
      case ButtonVariant.success:
        return AppColors.success;
    }
  }

  Color _getForegroundColor(BuildContext context, bool isEnabled) {
    if (!isEnabled) return AppColors.gray500;

    switch (variant) {
      case ButtonVariant.primary:
      case ButtonVariant.secondary:
      case ButtonVariant.danger:
      case ButtonVariant.success:
        return AppColors.white;
      case ButtonVariant.outline:
        return AppColors.primary;
    }
  }

  Color _getTextColor(BuildContext context, bool isEnabled) {
    if (!isEnabled) return AppColors.gray500;

    switch (variant) {
      case ButtonVariant.primary:
      case ButtonVariant.secondary:
      case ButtonVariant.danger:
      case ButtonVariant.success:
        return AppColors.white;
      case ButtonVariant.outline:
        return AppColors.primary;
    }
  }

  Color _getLoaderColor(BuildContext context) {
    switch (variant) {
      case ButtonVariant.primary:
      case ButtonVariant.secondary:
      case ButtonVariant.danger:
      case ButtonVariant.success:
        return AppColors.white;
      case ButtonVariant.outline:
        return AppColors.primary;
    }
  }

  BorderSide? _getBorderSide(BuildContext context, bool isEnabled) {
    if (variant != ButtonVariant.outline) return null;

    return BorderSide(
      color: isEnabled ? AppColors.primary : AppColors.gray300,
      width: 1.5,
    );
  }

  Color _getDisabledBackgroundColor(BuildContext context) {
    return AppColors.gray300;
  }

  Color _getDisabledForegroundColor(BuildContext context) {
    return AppColors.gray500;
  }
}