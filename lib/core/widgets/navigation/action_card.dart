import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';
import '../../../data/models/menu_action.dart';
import 'menu_action_icon_mapper.dart';

/// Fixed 96x96 (or equal square/flex cell when [expand] is true) POS action card.
class ActionCard extends StatefulWidget {
  const ActionCard({
    super.key,
    required this.action,
    required this.selected,
    required this.onTap,
    this.expand = false,
    this.width = AppSizes.actionCardWidth,
    this.height = AppSizes.actionCardHeight,
    this.iconSize = AppSizes.actionCardIconSize,
    this.labelFontSize = AppSizes.actionCardLabelFontSize,
    this.labelHeight = AppSizes.actionCardLabelHeight,
    this.iconLabelGap = AppSizes.actionCardIconLabelGap,
    this.horizontalPadding = AppSizes.actionCardPaddingH,
    this.verticalPadding = AppSizes.spaceMd,
  });

  final MenuAction action;
  final bool selected;
  final VoidCallback onTap;
  final bool expand;
  final double width;
  final double height;
  final double iconSize;
  final double labelFontSize;
  final double labelHeight;
  final double iconLabelGap;
  final double horizontalPadding;
  final double verticalPadding;

  @override
  State<ActionCard> createState() => _ActionCardState();
}

class _ActionCardState extends State<ActionCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final textTheme = Theme.of(context).textTheme;
    final isHighlighted = _hovered || widget.selected;

    final clampedScaler = MediaQuery.textScalerOf(context).clamp(
      minScaleFactor: AppSizes.cardMinTextScale,
      maxScaleFactor: AppSizes.cardMaxTextScale,
    );

    final borderRadius = BorderRadius.circular(AppSizes.radiusCard);
    final borderColor =
        isHighlighted ? posColors.cardHoverBorder : posColors.cardBorder;
    final borderWidth = isHighlighted
        ? AppSizes.actionCardSelectedBorderWidth
        : AppSizes.actionCardBorderWidth;

    final card = Semantics(
      button: true,
      selected: widget.selected,
      label: widget.action.label,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          boxShadow: [
            BoxShadow(
              color: posColors.cardShadow,
              blurRadius: AppSizes.cardShadowBlur,
              offset: const Offset(0, AppSizes.cardShadowOffsetY),
            ),
          ],
        ),
        child: Material(
          color: posColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius,
            side: BorderSide(color: borderColor, width: borderWidth),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: widget.onTap,
            onHover: (hovered) {
              if (_hovered != hovered) {
                setState(() => _hovered = hovered);
              }
            },
            hoverColor: posColors.cardHoverBackground,
            splashColor: posColors.accent.withValues(alpha: 0.16),
            highlightColor: posColors.accent.withValues(alpha: 0.08),
            borderRadius: borderRadius,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: widget.horizontalPadding,
                vertical: widget.verticalPadding,
              ),
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: clampedScaler,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      mapMenuActionIcon(widget.action.icon),
                      size: widget.iconSize,
                      color: posColors.cardContent,
                    ),
                    SizedBox(height: widget.iconLabelGap),
                    SizedBox(
                      height: widget.labelHeight,
                      width: double.infinity,
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          widget.action.label,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          softWrap: true,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelLarge?.copyWith(
                            color: posColors.cardContent,
                            fontSize: widget.labelFontSize,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (widget.expand) {
      return SizedBox(height: widget.height, child: card);
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: card,
    );
  }
}
