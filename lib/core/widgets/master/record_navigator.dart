import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';

/// Bottom record traversal strip with First, Prev, Next, and Last buttons.
class RecordNavigator extends StatelessWidget {
  const RecordNavigator({
    super.key,
    required this.onFirst,
    required this.onPrev,
    required this.onNext,
    required this.onLast,
    this.enabled = true,
  });

  final VoidCallback? onFirst;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;
  final VoidCallback? onLast;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSizes.spaceMd,
      runSpacing: AppSizes.spaceXs,
      children: [
        _NavButton(
          icon: Icons.first_page_rounded,
          label: 'First',
          onPressed: enabled ? onFirst : null,
        ),
        _NavButton(
          icon: Icons.chevron_left_rounded,
          label: 'Prev',
          onPressed: enabled ? onPrev : null,
        ),
        _NavButton(
          icon: Icons.chevron_right_rounded,
          label: 'Next',
          iconAfterLabel: true,
          onPressed: enabled ? onNext : null,
        ),
        _NavButton(
          icon: Icons.last_page_rounded,
          label: 'Last',
          iconAfterLabel: true,
          onPressed: enabled ? onLast : null,
        ),
      ],
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.iconAfterLabel = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool iconAfterLabel;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final textTheme = Theme.of(context).textTheme;
    final isEnabled = onPressed != null;

    final fg = isEnabled
        ? posColors.cardContent
        : posColors.cardContent.withValues(alpha: 0.4);

    return SizedBox(
      height: AppSizes.masterNavButtonHeight,
      child: Material(
        color: isEnabled
            ? posColors.cardBackground
            : posColors.cardBackground.withValues(alpha: 0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.masterFieldRadius),
          side: BorderSide(
            color: isEnabled
                ? posColors.cardBorder
                : posColors.cardBorder.withValues(alpha: 0.4),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.spaceLg),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!iconAfterLabel) ...[
                  Icon(icon, size: 18, color: fg),
                  const SizedBox(width: AppSizes.spaceXs),
                ],
                Text(
                  label,
                  style: textTheme.bodyMedium?.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (iconAfterLabel) ...[
                  const SizedBox(width: AppSizes.spaceXs),
                  Icon(icon, size: 18, color: fg),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
