import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';

/// Leading brand identity card displayed at the start of the POS toolbar.
class BrandCard extends StatelessWidget {
  const BrandCard({
    super.key,
    this.title = 'POS System',
    this.subtitle = 'Smart Billing Solution',
    this.expand = false,
    this.width,
    this.height = AppSizes.brandCardHeight,
    this.iconSize = AppSizes.brandIconSize,
    this.titleFontSize = AppSizes.brandTitleFontSize,
    this.subtitleFontSize = AppSizes.brandSubtitleFontSize,
    this.horizontalPadding = AppSizes.brandCardPaddingH,
    this.iconGap = AppSizes.spaceMd,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final bool expand;
  final double? width;
  final double height;
  final double iconSize;
  final double titleFontSize;
  final double subtitleFontSize;
  final double horizontalPadding;
  final double iconGap;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final textTheme = Theme.of(context).textTheme;
    final clampedScaler = MediaQuery.textScalerOf(context).clamp(
      minScaleFactor: AppSizes.cardMinTextScale,
      maxScaleFactor: AppSizes.brandMaxTextScale,
    );

    final content = MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: clampedScaler),
      child: Container(
        width: expand ? null : width,
        height: height,
        constraints: expand || width != null
            ? null
            : const BoxConstraints(minWidth: AppSizes.brandCardMinWidth),
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: AppSizes.brandCardPaddingV,
        ),
        decoration: BoxDecoration(
          color: posColors.brandBackground,
          borderRadius: BorderRadius.circular(AppSizes.radiusCard),
          boxShadow: [
            BoxShadow(
              color: posColors.cardShadow,
              blurRadius: AppSizes.cardShadowBlur,
              offset: const Offset(0, AppSizes.cardShadowOffsetY),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              color: posColors.brandIcon,
              size: iconSize,
            ),
            SizedBox(width: iconGap),
            Flexible(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleLarge?.copyWith(
                      color: posColors.onBrand,
                      fontSize: titleFontSize,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spaceXs / 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: posColors.onBrandMuted,
                      fontSize: subtitleFontSize,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    final wrapped = onTap == null
        ? content
        : MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: onTap,
              child: content,
            ),
          );

    return expand ? SizedBox(width: double.infinity, child: wrapped) : wrapped;
  }
}
