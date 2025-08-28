import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

class ErrorWidget extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onRetry;
  final String retryButtonText;
  final IconData? icon;

  const ErrorWidget({
    super.key,
    required this.title,
    required this.message,
    required this.onRetry,
    this.retryButtonText = 'Try Again',
    this.icon = Icons.error_outline,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spacingLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: AppDimensions.iconSizeExtraLarge,
              color: AppColors.error,
            ),
            const SizedBox(height: AppDimensions.spacingLarge),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppColors.error,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppDimensions.spacingMedium),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.gray600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.spacingLarge),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacingLarge,
                  vertical: AppDimensions.spacingMedium,
                ),
              ),
              child: Text(retryButtonText),
            ),
          ],
        ),
      ),
    );
  }
}

class NetworkErrorWidget extends StatelessWidget {
  final VoidCallback onRetry;
  final String retryButtonText;

  const NetworkErrorWidget({
    super.key,
    required this.onRetry,
    this.retryButtonText = 'Try Again',
  });

  @override
  Widget build(BuildContext context) {
    return ErrorWidget(
      title: 'Network Error',
      message: 'Unable to connect to the server. Please check your internet connection and try again.',
      onRetry: onRetry,
      retryButtonText: retryButtonText,
      icon: Icons.wifi_off,
    );
  }
}

class NotFoundErrorWidget extends StatelessWidget {
  final String itemName;
  final VoidCallback onRetry;
  final String retryButtonText;

  const NotFoundErrorWidget({
    super.key,
    required this.itemName,
    required this.onRetry,
    this.retryButtonText = 'Go Back',
  });

  @override
  Widget build(BuildContext context) {
    return ErrorWidget(
      title: '$itemName Not Found',
      message: 'The requested $itemName could not be found. It may have been removed or you may not have permission to view it.',
      onRetry: onRetry,
      retryButtonText: retryButtonText,
      icon: Icons.search_off,
    );
  }
}

class PermissionErrorWidget extends StatelessWidget {
  final String requiredPermission;
  final VoidCallback onRequestPermission;
  final String requestButtonText;

  const PermissionErrorWidget({
    super.key,
    required this.requiredPermission,
    required this.onRequestPermission,
    this.requestButtonText = 'Grant Permission',
  });

  @override
  Widget build(BuildContext context) {
    return ErrorWidget(
      title: 'Permission Required',
      message: 'This feature requires $requiredPermission permission to function properly.',
      onRetry: onRequestPermission,
      retryButtonText: requestButtonText,
      icon: Icons.lock_outline,
    );
  }
}

class ErrorScreen extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onRetry;
  final String retryButtonText;
  final IconData? icon;

  const ErrorScreen({
    super.key,
    required this.title,
    required this.message,
    required this.onRetry,
    this.retryButtonText = 'Try Again',
    this.icon = Icons.error_outline,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ErrorWidget(
        title: title,
        message: message,
        onRetry: onRetry,
        retryButtonText: retryButtonText,
        icon: icon,
      ),
    );
  }
}

class ErrorMessage extends StatelessWidget {
  final String message;
  final bool isDense;
  final Color? backgroundColor;
  final Color? textColor;

  const ErrorMessage({
    super.key,
    required this.message,
    this.isDense = false,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: isDense
          ? const EdgeInsets.all(AppDimensions.spacingSmall)
          : const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.error.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
        border: Border.all(
          color: AppColors.error.withOpacity(0.3),
          width: 1.0,
        ),
      ),
      child: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: textColor ?? AppColors.error,
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}