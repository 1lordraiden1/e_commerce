import 'package:flutter/material.dart';
import 'package:e_commerce/core/theme/app_colors.dart';
import 'package:e_commerce/core/theme/app_text_styles.dart';
import 'package:e_commerce/core/utils/navigation_service.dart';

/// A custom app bar widget with various styles and configurations.
class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final List<Widget>? actions;
  final Widget? leading;
  final Widget? titleWidget;
  final bool centerTitle;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;
  final PreferredSizeWidget? bottom;
  final bool showSearchBox;
  final Function(String)? onSearch;
  final String? searchHint;
  final VoidCallback? onBackPressed;

  const AppBarWidget({
    Key? key,
    required this.title,
    this.showBackButton = true,
    this.actions,
    this.leading,
    this.titleWidget,
    this.centerTitle = true,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 0,
    this.bottom,
    this.showSearchBox = false,
    this.onSearch,
    this.searchHint,
    this.onBackPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return AppBar(
      title: showSearchBox
          ? _buildSearchBox(context)
          : titleWidget ?? Text(
              title,
              style: isDarkMode
                  ? AppTextStyles.darkTitleLarge
                  : AppTextStyles.lightTitleLarge,
            ),
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ?? theme.scaffoldBackgroundColor,
      foregroundColor: foregroundColor ?? (isDarkMode ? AppColors.darkOnSurface : AppColors.lightOnSurface),
      elevation: elevation,
      shadowColor: theme.shadowColor.withOpacity(0.1),
      leading: leading ?? (showBackButton ? _buildBackButton(context) : null),
      actions: actions,
      bottom: bottom,
    );
  }

  Widget _buildBackButton(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return IconButton(
      icon: Icon(
        Icons.arrow_back_ios_new,
        color: foregroundColor ?? (isDarkMode ? AppColors.darkOnSurface : AppColors.lightOnSurface),
        size: 20,
      ),
      onPressed: onBackPressed ?? () {
        NavigationService().goBack();
      },
    );
  }

  Widget _buildSearchBox(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        onChanged: onSearch,
        decoration: InputDecoration(
          hintText: searchHint ?? 'Search...',
          hintStyle: isDarkMode
              ? AppTextStyles.darkBodyMedium.copyWith(color: AppColors.darkHintText)
              : AppTextStyles.lightBodyMedium.copyWith(color: AppColors.lightHintText),
          prefixIcon: Icon(
            Icons.search,
            color: isDarkMode ? AppColors.darkHintText : AppColors.lightHintText,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
        ),
        style: isDarkMode
            ? AppTextStyles.darkBodyMedium
            : AppTextStyles.lightBodyMedium,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(bottom != null
      ? kToolbarHeight + bottom!.preferredSize.height
      : kToolbarHeight);
}

/// A custom sliver app bar widget with various styles and configurations.
class SliverAppBarWidget extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final List<Widget>? actions;
  final Widget? leading;
  final Widget? titleWidget;
  final bool centerTitle;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double expandedHeight;
  final Widget? flexibleSpace;
  final bool pinned;
  final bool floating;
  final bool snap;
  final PreferredSizeWidget? bottom;
  final VoidCallback? onBackPressed;

  const SliverAppBarWidget({
    Key? key,
    required this.title,
    this.showBackButton = true,
    this.actions,
    this.leading,
    this.titleWidget,
    this.centerTitle = true,
    this.backgroundColor,
    this.foregroundColor,
    this.expandedHeight = 200,
    this.flexibleSpace,
    this.pinned = true,
    this.floating = false,
    this.snap = false,
    this.bottom,
    this.onBackPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return SliverAppBar(
      title: titleWidget ?? Text(
        title,
        style: isDarkMode
            ? AppTextStyles.darkTitleLarge
            : AppTextStyles.lightTitleLarge,
      ),
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ?? theme.scaffoldBackgroundColor,
      foregroundColor: foregroundColor ?? (isDarkMode ? AppColors.darkOnSurface : AppColors.lightOnSurface),
      elevation: 0,
      shadowColor: theme.shadowColor.withOpacity(0.1),
      leading: leading ?? (showBackButton ? _buildBackButton(context) : null),
      actions: actions,
      expandedHeight: expandedHeight,
      flexibleSpace: flexibleSpace,
      pinned: pinned,
      floating: floating,
      snap: snap,
      bottom: bottom,
    );
  }

  Widget _buildBackButton(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return IconButton(
      icon: Icon(
        Icons.arrow_back_ios_new,
        color: foregroundColor ?? (isDarkMode ? AppColors.darkOnSurface : AppColors.lightOnSurface),
        size: 20,
      ),
      onPressed: onBackPressed ?? () {
        NavigationService().goBack();
      },
    );
  }
}