import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../blocs/auth_bloc.dart';
import '../blocs/auth_event.dart';

class SocialLoginButtons extends StatelessWidget {
  const SocialLoginButtons({super.key});

  void _handleGoogleLogin(BuildContext context) {
    context.read<AuthBloc>().add(GoogleSignInRequested());
  }

  void _handleFacebookLogin(BuildContext context) {
    context.read<AuthBloc>().add(FacebookSignInRequested());
  }

  void _handleAppleLogin(BuildContext context) {
    context.read<AuthBloc>().add(AppleSignInRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.spacingMedium,
              ),
              child: Text(
                AppStrings.orContinueWith,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingLarge),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildSocialButton(
              icon: Icons.g_mobiledata,
              onPressed: () => _handleGoogleLogin(context),
            ),
            _buildSocialButton(
              icon: Icons.facebook,
              onPressed: () => _handleFacebookLogin(context),
            ),
            _buildSocialButton(
              icon: Icons.apple,
              onPressed: () => _handleAppleLogin(context),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      icon: Icon(icon, size: 32),
      style: IconButton.styleFrom(
        backgroundColor: AppColors.background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
          side: BorderSide(color: AppColors.border),
        ),
        padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      ),
      onPressed: onPressed,
    );
  }
}