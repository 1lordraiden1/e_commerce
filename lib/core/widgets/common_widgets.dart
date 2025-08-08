import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:e_commerce/core/theme/app_colors.dart';
import 'package:e_commerce/core/theme/app_text_styles.dart';

/// A custom button widget with various styles.
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isDisabled;
  final ButtonType buttonType;
  final ButtonSize buttonSize;
  final IconData? icon;
  final double? width;
  final double? height;

  const AppButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.buttonType = ButtonType.primary,
    this.buttonSize = ButtonSize.medium,
    this.icon,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    // Define button styles based on type
    Color backgroundColor;
    Color textColor;
    Color borderColor;

    switch (buttonType) {
      case ButtonType.primary:
        backgroundColor = isDisabled
            ? (isDarkMode ? AppColors.darkGrey : AppColors.lightGrey)
            : theme.primaryColor;
        textColor = isDisabled
            ? (isDarkMode
                  ? AppColors.darkDisabledText
                  : AppColors.lightDisabledText)
            : Colors.white;
        borderColor = Colors.transparent;
        break;
      case ButtonType.secondary:
        backgroundColor = Colors.transparent;
        textColor = isDisabled
            ? (isDarkMode
                  ? AppColors.darkDisabledText
                  : AppColors.lightDisabledText)
            : theme.primaryColor;
        borderColor = isDisabled
            ? (isDarkMode ? AppColors.darkGrey : AppColors.lightGrey)
            : theme.primaryColor;
        break;
      case ButtonType.text:
        backgroundColor = Colors.transparent;
        textColor = isDisabled
            ? (isDarkMode
                  ? AppColors.darkDisabledText
                  : AppColors.lightDisabledText)
            : theme.primaryColor;
        borderColor = Colors.transparent;
        break;
    }

    // Define button size
    double buttonHeight;
    double buttonWidth;
    double fontSize;
    double iconSize;
    EdgeInsets padding;

    switch (buttonSize) {
      case ButtonSize.small:
        buttonHeight = 36;
        buttonWidth = width ?? double.infinity;
        fontSize = 14;
        iconSize = 16;
        padding = const EdgeInsets.symmetric(horizontal: 12);
        break;
      case ButtonSize.medium:
        buttonHeight = 48;
        buttonWidth = width ?? double.infinity;
        fontSize = 16;
        iconSize = 20;
        padding = const EdgeInsets.symmetric(horizontal: 16);
        break;
      case ButtonSize.large:
        buttonHeight = 56;
        buttonWidth = width ?? double.infinity;
        fontSize = 18;
        iconSize = 24;
        padding = const EdgeInsets.symmetric(horizontal: 24);
        break;
    }

    return SizedBox(
      width: buttonWidth,
      height: height ?? buttonHeight,
      child: ElevatedButton(
        onPressed: isDisabled || isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          disabledBackgroundColor: backgroundColor,
          disabledForegroundColor: textColor,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: borderColor),
          ),
          elevation: buttonType == ButtonType.text ? 0 : 2,
          shadowColor: buttonType == ButtonType.text
              ? Colors.transparent
              : theme.shadowColor.withOpacity(0.3),
        ),
        child: isLoading
            ? SizedBox(
                width: iconSize,
                height: iconSize,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: iconSize),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    text,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// Button types for [AppButton].
enum ButtonType { primary, secondary, text }

/// Button sizes for [AppButton].
enum ButtonSize { small, medium, large }

/// A custom text field widget with various styles.
class AppTextField extends StatelessWidget {
  final String? label;
  final String? hint;
  final String? errorText;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool readOnly;
  final bool enabled;
  final int? maxLines;
  final int? maxLength;
  final Widget? prefix;
  final Widget? suffix;
  final VoidCallback? onTap;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final String? Function(String?)? validator;

  const AppTextField({
    Key? key,
    this.label,
    this.hint,
    this.errorText,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.readOnly = false,
    this.enabled = true,
    this.maxLines = 1,
    this.maxLength,
    this.prefix,
    this.suffix,
    this.onTap,
    this.onChanged,
    this.onSubmitted,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: isDarkMode
                ? AppTextStyles.darkLabelMedium
                : AppTextStyles.lightLabelMedium,
          ),
          const SizedBox(height: 8),
        ],
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          readOnly: readOnly,
          enabled: enabled,
          maxLines: maxLines,
          maxLength: maxLength,
          onTap: onTap,
          onChanged: onChanged,
          onFieldSubmitted: onSubmitted,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            errorText: errorText,
            prefixIcon: prefix,
            suffixIcon: suffix,
            filled: true,
            fillColor: isDarkMode
                ? AppColors.darkSurfaceVariant
                : AppColors.lightSurfaceVariant,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: isDarkMode
                    ? AppColors.darkOutline
                    : AppColors.lightOutline,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: isDarkMode
                    ? AppColors.darkOutline
                    : AppColors.lightOutline,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: theme.primaryColor, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: theme.colorScheme.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: theme.colorScheme.error, width: 2),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: isDarkMode
                    ? AppColors.darkDisabledOutline
                    : AppColors.lightDisabledOutline,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }
}

/// A custom card widget with various styles.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final double borderRadius;
  final Color? backgroundColor;
  final Color? shadowColor;
  final double elevation;
  final VoidCallback? onTap;

  const AppCard({
    Key? key,
    required this.child,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.borderRadius = 12,
    this.backgroundColor,
    this.shadowColor,
    this.elevation = 2,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        margin: margin,
        decoration: BoxDecoration(
          color:
              backgroundColor ??
              (isDarkMode ? AppColors.darkSurface : AppColors.lightSurface),
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: [
            BoxShadow(
              color: (shadowColor ?? theme.shadowColor).withOpacity(0.1),
              blurRadius: elevation * 2,
              offset: Offset(0, elevation),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: Padding(
            padding: padding ?? const EdgeInsets.all(16),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// A custom network image widget with loading and error states.
class AppNetworkImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? placeholder;
  final Widget? errorWidget;

  const AppNetworkImage({
    Key? key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholder,
    this.errorWidget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) =>
            placeholder ??
            Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(theme.primaryColor),
                ),
              ),
            ),
        errorWidget: (context, url, error) =>
            errorWidget ??
            Container(
              color: isDarkMode
                  ? AppColors.darkSurfaceVariant
                  : AppColors.lightSurfaceVariant,
              child: Center(
                child: Icon(
                  Icons.error_outline,
                  color: isDarkMode
                      ? AppColors.darkError
                      : AppColors.lightError,
                  size: 24,
                ),
              ),
            ),
      ),
    );
  }
}

/// A custom SVG image widget.
class AppSvgImage extends StatelessWidget {
  final String assetName;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color? color;

  const AppSvgImage({
    Key? key,
    required this.assetName,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetName,
      width: width,
      height: height,
      fit: fit,
      colorFilter: color != null
          ? ColorFilter.mode(color!, BlendMode.srcIn)
          : null,
    );
  }
}

/// A custom Lottie animation widget.
class AppLottieAnimation extends StatelessWidget {
  final String assetName;
  final double? width;
  final double? height;
  final BoxFit fit;
  final bool repeat;
  final bool animate;
  final AnimationController? controller;

  const AppLottieAnimation({
    Key? key,
    required this.assetName,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.repeat = true,
    this.animate = true,
    this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Lottie.asset(
      assetName,
      width: width,
      height: height,
      fit: fit,
      repeat: repeat,
      animate: animate,
      controller: controller,
    );
  }
}

/// A custom loading indicator widget.
class AppLoadingIndicator extends StatelessWidget {
  final double size;
  final Color? color;
  final String? message;

  const AppLoadingIndicator({
    Key? key,
    this.size = 40,
    this.color,
    this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(
                color ?? theme.primaryColor,
              ),
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: 16),
            Text(
              message!,
              style: isDarkMode
                  ? AppTextStyles.darkBodyMedium
                  : AppTextStyles.lightBodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

/// A custom empty state widget.
class AppEmptyState extends StatelessWidget {
  final String title;
  final String message;
  final String? buttonText;
  final VoidCallback? onButtonPressed;
  final String? imagePath;
  final double? imageWidth;
  final double? imageHeight;

  const AppEmptyState({
    Key? key,
    required this.title,
    required this.message,
    this.buttonText,
    this.onButtonPressed,
    this.imagePath,
    this.imageWidth = 200,
    this.imageHeight = 200,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (imagePath != null) ...[
              if (imagePath!.endsWith('.svg'))
                AppSvgImage(
                  assetName: imagePath!,
                  width: imageWidth,
                  height: imageHeight,
                )
              else if (imagePath!.endsWith('.json'))
                AppLottieAnimation(
                  assetName: imagePath!,
                  width: imageWidth,
                  height: imageHeight,
                )
              else
                Image.asset(imagePath!, width: imageWidth, height: imageHeight),
              const SizedBox(height: 24),
            ],
            Text(
              title,
              style: isDarkMode
                  ? AppTextStyles.darkHeadlineSmall
                  : AppTextStyles.lightHeadlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: isDarkMode
                  ? AppTextStyles.darkBodyMedium
                  : AppTextStyles.lightBodyMedium,
              textAlign: TextAlign.center,
            ),
            if (buttonText != null && onButtonPressed != null) ...[
              const SizedBox(height: 24),
              AppButton(
                text: buttonText!,
                onPressed: onButtonPressed!,
                buttonType: ButtonType.primary,
                buttonSize: ButtonSize.medium,
                width: 200,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A custom error state widget.
class AppErrorState extends StatelessWidget {
  final String title;
  final String message;
  final String? buttonText;
  final VoidCallback? onButtonPressed;
  final String? imagePath;
  final double? imageWidth;
  final double? imageHeight;

  const AppErrorState({
    Key? key,
    required this.title,
    required this.message,
    this.buttonText,
    this.onButtonPressed,
    this.imagePath,
    this.imageWidth = 200,
    this.imageHeight = 200,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (imagePath != null) ...[
              if (imagePath!.endsWith('.svg'))
                AppSvgImage(
                  assetName: imagePath!,
                  width: imageWidth,
                  height: imageHeight,
                )
              else if (imagePath!.endsWith('.json'))
                AppLottieAnimation(
                  assetName: imagePath!,
                  width: imageWidth,
                  height: imageHeight,
                )
              else
                Image.asset(imagePath!, width: imageWidth, height: imageHeight),
              const SizedBox(height: 24),
            ] else
              Icon(
                Icons.error_outline,
                size: 80,
                color: theme.colorScheme.error,
              ),
            const SizedBox(height: 24),
            Text(
              title,
              style: isDarkMode
                  ? AppTextStyles.darkHeadlineSmall
                  : AppTextStyles.lightHeadlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: isDarkMode
                  ? AppTextStyles.darkBodyMedium
                  : AppTextStyles.lightBodyMedium,
              textAlign: TextAlign.center,
            ),
            if (buttonText != null && onButtonPressed != null) ...[
              const SizedBox(height: 24),
              AppButton(
                text: buttonText!,
                onPressed: onButtonPressed!,
                buttonType: ButtonType.primary,
                buttonSize: ButtonSize.medium,
                width: 200,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A custom badge widget.
class AppBadge extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const AppBadge({
    Key? key,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.borderRadius = 12,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color:
            backgroundColor ??
            (isDarkMode ? AppColors.darkOutline : AppColors.lightOutline),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color:
              textColor ??
              (isDarkMode ? AppColors.darkOutline : AppColors.lightOutline),
        ),
      ),
    );
  }
}

/// A custom divider widget.
class AppDivider extends StatelessWidget {
  final double height;
  final double thickness;
  final Color? color;
  final double indent;
  final double endIndent;

  const AppDivider({
    Key? key,
    this.height = 1,
    this.thickness = 1,
    this.color,
    this.indent = 0,
    this.endIndent = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Divider(
      height: height,
      thickness: thickness,
      color:
          color ??
          (isDarkMode ? AppColors.darkOutline : AppColors.lightOutline),
      indent: indent,
      endIndent: endIndent,
    );
  }
}

/// A custom rating bar widget.
class AppRatingBar extends StatelessWidget {
  final double rating;
  final double size;
  final Color? activeColor;
  final Color? inactiveColor;
  final int count;
  final bool showLabel;
  final TextStyle? labelStyle;

  const AppRatingBar({
    Key? key,
    required this.rating,
    this.size = 20,
    this.activeColor,
    this.inactiveColor,
    this.count = 5,
    this.showLabel = false,
    this.labelStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final active = activeColor ?? AppColors.ratingColor;
    final inactive =
        inactiveColor ??
        (isDarkMode ? AppColors.darkOutline : AppColors.lightOutline);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(count, (index) {
            final isActive = index < rating.floor();
            final isHalf = index == rating.floor() && rating % 1 != 0;

            return Icon(
              isHalf
                  ? Icons.star_half
                  : (isActive ? Icons.star : Icons.star_border),
              color: isActive || isHalf ? active : inactive,
              size: size,
            );
          }),
        ),
        if (showLabel) ...[
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style:
                labelStyle ??
                (isDarkMode
                    ? AppTextStyles.darkBodyMedium
                    : AppTextStyles.lightBodyMedium),
          ),
        ],
      ],
    );
  }
}

/// A custom price widget.
class AppPrice extends StatelessWidget {
  final double price;
  final double? originalPrice;
  final TextStyle? priceStyle;
  final TextStyle? originalPriceStyle;
  final bool showCurrency;
  final String currencySymbol;
  final bool showDiscount;

  const AppPrice({
    Key? key,
    required this.price,
    this.originalPrice,
    this.priceStyle,
    this.originalPriceStyle,
    this.showCurrency = true,
    this.currencySymbol = '\$',
    this.showDiscount = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final hasDiscount = originalPrice != null && originalPrice! > price;
    final discountPercentage = hasDiscount
        ? ((originalPrice! - price) / originalPrice! * 100).round()
        : 0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          showCurrency
              ? '$currencySymbol${price.toStringAsFixed(2)}'
              : price.toStringAsFixed(2),
          style:
              priceStyle ??
              (isDarkMode
                  ? AppTextStyles.darkPriceText
                  : AppTextStyles.lightPriceText),
        ),
        if (hasDiscount) ...[
          const SizedBox(width: 8),
          Text(
            showCurrency
                ? '$currencySymbol${originalPrice!.toStringAsFixed(2)}'
                : originalPrice!.toStringAsFixed(2),
            style:
                originalPriceStyle ??
                (isDarkMode
                    ? AppTextStyles.darkOriginalPriceText
                    : AppTextStyles.lightOriginalPriceText),
          ),
          if (showDiscount) ...[
            const SizedBox(width: 8),
            AppBadge(
              text: '-$discountPercentage%',
              backgroundColor: AppColors.discountBadgeBackground,
              textColor: AppColors.discountBadgeText,
              borderRadius: 4,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            ),
          ],
        ],
      ],
    );
  }
}

/// A custom quantity selector widget.
class AppQuantitySelector extends StatelessWidget {
  final int quantity;
  final int minQuantity;
  final int maxQuantity;
  final Function(int) onChanged;
  final double? width;
  final double height;
  final double iconSize;

  const AppQuantitySelector({
    Key? key,
    required this.quantity,
    this.minQuantity = 1,
    this.maxQuantity = 99,
    required this.onChanged,
    this.width,
    this.height = 36,
    this.iconSize = 20,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        border: Border.all(
          color: isDarkMode ? AppColors.darkOutline : AppColors.lightOutline,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: width == null ? MainAxisSize.min : MainAxisSize.max,
        children: [
          _buildButton(context, Icons.remove, () {
            if (quantity > minQuantity) {
              onChanged(quantity - 1);
            }
          }, quantity <= minQuantity),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              quantity.toString(),
              style: isDarkMode
                  ? AppTextStyles.darkBodyMedium
                  : AppTextStyles.lightBodyMedium,
            ),
          ),
          _buildButton(context, Icons.add, () {
            if (quantity < maxQuantity) {
              onChanged(quantity + 1);
            }
          }, quantity >= maxQuantity),
        ],
      ),
    );
  }

  Widget _buildButton(
    BuildContext context,
    IconData icon,
    VoidCallback onPressed,
    bool isDisabled,
  ) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: isDisabled ? null : onPressed,
      child: Container(
        width: height,
        height: height,
        decoration: BoxDecoration(
          color: isDisabled
              ? (isDarkMode
                    ? AppColors.darkSurfaceVariant
                    : AppColors.lightSurfaceVariant)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: iconSize,
          color: isDisabled
              ? (isDarkMode
                    ? AppColors.darkDisabledText
                    : AppColors.lightDisabledText)
              : (isDarkMode
                    ? AppColors.darkOnSurface
                    : AppColors.lightOnSurface),
        ),
      ),
    );
  }
}
