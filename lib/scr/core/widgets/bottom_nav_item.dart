import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_strings.dart';

enum BottomNavItem {
  dashboard(0, Icons.dashboard, AppStrings.dashboard),
  calls(1, Icons.phone, AppStrings.calls),
  messages(2, Icons.message, AppStrings.messages),
  leads(3, Icons.people, AppStrings.leads),
  analytics(4, Icons.analytics, AppStrings.analytics);

  final int index;
  final IconData icon;
  final String label;

  const BottomNavItem(this.index, this.icon, this.label);
}

class BottomNavBar extends StatelessWidget {
  final BottomNavItem currentItem;
  final Function(BottomNavItem) onItemSelected;
  final bool isVisible;

  const BottomNavBar({
    super.key,
    required this.currentItem,
    required this.onItemSelected,
    this.isVisible = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!isVisible) return const SizedBox.shrink();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.greyLight.withOpacity(0.5),
            blurRadius: 8.0,
            offset: const Offset(0, -2),
          ),
        ],
        border: Border(top: BorderSide(color: AppColors.greyLight, width: 0.5)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: BottomNavItem.values.map((item) {
            return _buildNavItem(item, context);
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildNavItem(BottomNavItem item, BuildContext context) {
    final bool isSelected = currentItem == item;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onItemSelected(item),
          splashColor: AppColors.primary.withOpacity(0.2),
          highlightColor: AppColors.primary.withOpacity(0.1),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingS),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  item.icon,
                  size: AppDimensions.iconSizeM,
                  color: isSelected ? AppColors.primary : AppColors.greyDark,
                ),
                SizedBox(height: AppDimensions.paddingXS),
                Text(
                  item.label,
                  style: TextStyle(
                    fontSize: AppDimensions.fontSizeXS,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? AppColors.primary : AppColors.greyDark,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}