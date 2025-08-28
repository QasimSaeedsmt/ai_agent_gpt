import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_strings.dart';
import '../utilis/logger.dart';


class AppBarCustom extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool automaticallyImplyLeading;
  final Widget? leading;
  final Color? backgroundColor;
  final Color? titleColor;
  final double? elevation;
  final bool showProfileAvatar;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationTap;

  const AppBarCustom({
    super.key,
    required this.title,
    this.actions,
    this.automaticallyImplyLeading = true,
    this.leading,
    this.backgroundColor,
    this.titleColor,
    this.elevation,
    this.showProfileAvatar = true,
    this.onProfileTap,
    this.onNotificationTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          color: titleColor ?? AppColors.textPrimary,
          fontSize: AppDimensions.fontSizeL,
          fontWeight: FontWeight.w600,
        ),
      ),
      automaticallyImplyLeading: automaticallyImplyLeading,
      leading: leading,
      backgroundColor: backgroundColor ?? AppColors.primary,
      elevation: elevation ?? 2.0,
      iconTheme: const IconThemeData(color: AppColors.white),
      titleTextStyle: TextStyle(
        color: titleColor ?? AppColors.white,
        fontSize: AppDimensions.fontSizeL,
        fontWeight: FontWeight.w600,
      ),
      actions: [
        if (showProfileAvatar) _buildNotificationIcon(context),
        if (showProfileAvatar) _buildProfileAvatar(context),
        ...?actions,
      ],
    );
  }

  Widget _buildNotificationIcon(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.notifications_outlined),
      onPressed: onNotificationTap ?? () {
        Logger.debug('Notification icon tapped');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.notificationsComingSoon)),
        );
      },
      tooltip: AppStrings.notifications,
    );
  }

  Widget _buildProfileAvatar(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthAuthenticated) {
          return _buildUserAvatar(state.user, context);
        }
        return CircleAvatar(
          backgroundColor: AppColors.greyLight,
          child:  Icon(Icons.person, color: AppColors.greyDark),
        );
      },
    );
  }

  Widget _buildUserAvatar(User user, BuildContext context) {
    return GestureDetector(
      onTap: onProfileTap ?? () {
        Logger.debug('Profile avatar tapped for user: ${user.email}');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.profileComingSoon)),
        );
      },
      child: CircleAvatar(
        backgroundColor: AppColors.secondary,
        foregroundColor: AppColors.white,
        backgroundImage: user.profileImageUrl != null
            ? NetworkImage(user.profileImageUrl!)
            : null,
        child: user.profileImageUrl == null
            ? Text(
          user.getInitials(),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: AppDimensions.fontSizeM,
          ),
        )
            : null,
      ),
    );
  }
}