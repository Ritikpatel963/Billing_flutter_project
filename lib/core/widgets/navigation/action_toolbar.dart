import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';
import '../../utils/responsive.dart';
import '../../../data/models/menu_action.dart';
import 'action_card.dart';
import 'brand_card.dart';

/// Sizing metrics so all desktop toolbar cards fit cleanly in one row with no scrollbar.
class _ToolbarMetrics {
  const _ToolbarMetrics({
    required this.gap,
    required this.brandWidth,
    required this.height,
    required this.brandIconSize,
    required this.brandTitleFontSize,
    required this.brandSubtitleFontSize,
    required this.brandPaddingH,
    required this.brandIconGap,
    required this.iconSize,
    required this.labelFontSize,
    required this.labelHeight,
    required this.iconLabelGap,
    required this.cardPaddingH,
    required this.cardPaddingV,
  });

  final double gap;
  final double brandWidth;
  final double height;
  final double brandIconSize;
  final double brandTitleFontSize;
  final double brandSubtitleFontSize;
  final double brandPaddingH;
  final double brandIconGap;
  final double iconSize;
  final double labelFontSize;
  final double labelHeight;
  final double iconLabelGap;
  final double cardPaddingH;
  final double cardPaddingV;

  static _ToolbarMetrics forWidth(double width) {
    if (width >= 1450) {
      return _ToolbarMetrics(
        gap: 6,
        brandWidth: (width * 0.125).clamp(180.0, 200.0),
        height: 92,
        brandIconSize: 32,
        brandTitleFontSize: 18,
        brandSubtitleFontSize: 11.5,
        brandPaddingH: 12,
        brandIconGap: 8,
        iconSize: 29,
        labelFontSize: 11.5,
        labelHeight: 32,
        iconLabelGap: 5,
        cardPaddingH: 3,
        cardPaddingV: 6,
      );
    }
    if (width >= 1320) {
      return _ToolbarMetrics(
        gap: 4,
        brandWidth: (width * 0.12).clamp(160.0, 178.0),
        height: 88,
        brandIconSize: 30,
        brandTitleFontSize: 16.5,
        brandSubtitleFontSize: 11,
        brandPaddingH: 10,
        brandIconGap: 6,
        iconSize: 27,
        labelFontSize: 11,
        labelHeight: 30,
        iconLabelGap: 5,
        cardPaddingH: 2,
        cardPaddingV: 6,
      );
    }
    return _ToolbarMetrics(
      gap: 4,
      brandWidth: (width * 0.12).clamp(146.0, 160.0),
      height: 84,
      brandIconSize: 28,
      brandTitleFontSize: 15.5,
      brandSubtitleFontSize: 10.5,
      brandPaddingH: 10,
      brandIconGap: 6,
      iconSize: 25,
      labelFontSize: 10.5,
      labelHeight: 28,
      iconLabelGap: 4,
      cardPaddingH: 2,
      cardPaddingV: 6,
    );
  }
}

/// Desktop and tablet toolbar displaying the brand card and all action cards.
/// On desktop, all items fit in one crisp row with no scrollbar; tablets wrap cleanly.
class ActionToolbar extends StatelessWidget {
  const ActionToolbar({
    super.key,
    required this.actions,
    required this.selectedActionId,
    required this.onActionTap,
    this.onBrandTap,
  });

  final List<MenuAction> actions;
  final String? selectedActionId;
  final ValueChanged<MenuAction> onActionTap;
  final VoidCallback? onBrandTap;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;

    return Container(
      width: double.infinity,
      color: posColors.toolbarBackground,
      padding: const EdgeInsets.all(AppSizes.toolbarPadding),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final fullRowWidth = AppSizes.brandCardMinWidth +
              actions.length * AppSizes.actionCardWidth +
              actions.length * AppSizes.toolbarGap;

          // Wide desktop: exact 96x96 cards in one row.
          if (width >= fullRowWidth) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                BrandCard(onTap: onBrandTap),
                for (final action in actions) ...[
                  const SizedBox(width: AppSizes.toolbarGap),
                  ActionCard(
                    key: ValueKey(action.id),
                    action: action,
                    selected: action.id == selectedActionId,
                    onTap: () => onActionTap(action),
                  ),
                ],
              ],
            );
          }

          // Standard laptop/desktop: single full-width row, no scrollbar.
          if (Responsive.isDesktop(width + AppSizes.toolbarPadding * 2)) {
            final metrics = _ToolbarMetrics.forWidth(width);
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                BrandCard(
                  width: metrics.brandWidth,
                  height: metrics.height,
                  iconSize: metrics.brandIconSize,
                  titleFontSize: metrics.brandTitleFontSize,
                  subtitleFontSize: metrics.brandSubtitleFontSize,
                  horizontalPadding: metrics.brandPaddingH,
                  iconGap: metrics.brandIconGap,
                  onTap: onBrandTap,
                ),
                for (final action in actions) ...[
                  SizedBox(width: metrics.gap),
                  Expanded(
                    child: ActionCard(
                      key: ValueKey(action.id),
                      action: action,
                      selected: action.id == selectedActionId,
                      expand: true,
                      height: metrics.height,
                      iconSize: metrics.iconSize,
                      labelFontSize: metrics.labelFontSize,
                      labelHeight: metrics.labelHeight,
                      iconLabelGap: metrics.iconLabelGap,
                      horizontalPadding: metrics.cardPaddingH,
                      verticalPadding: metrics.cardPaddingV,
                      onTap: () => onActionTap(action),
                    ),
                  ),
                ],
              ],
            );
          }

          // Tablet (600..1099px): clean wrap with exact 96x96 cards, no scrollbar.
          return Wrap(
            spacing: AppSizes.toolbarGap,
            runSpacing: AppSizes.toolbarGap,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              BrandCard(onTap: onBrandTap),
              for (final action in actions)
                ActionCard(
                  key: ValueKey(action.id),
                  action: action,
                  selected: action.id == selectedActionId,
                  onTap: () => onActionTap(action),
                ),
            ],
          );
        },
      ),
    );
  }
}
