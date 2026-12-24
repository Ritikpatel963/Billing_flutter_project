import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';

enum MasterActionVariant { add, edit, save, delete, cancel, exit }

/// Uniform action button for Master screens with pastel tint, icon, label, and shortcut.
class MasterActionButton extends StatelessWidget {
  const MasterActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.shortcut,
    required this.variant,
    required this.onPressed,
    this.compactHorizontal = false,
  });

  final IconData icon;
  final String label;
  final String shortcut;
  final MasterActionVariant variant;
  final VoidCallback? onPressed;
  final bool compactHorizontal;

  (Color bg, Color fg) _paletteFor(PosColors posColors) {
    return switch (variant) {
      MasterActionVariant.add => (posColors.addBg, posColors.addIcon),
      MasterActionVariant.edit => (posColors.editBg, posColors.editIcon),
      MasterActionVariant.save => (posColors.saveBg, posColors.saveIcon),
      MasterActionVariant.delete => (posColors.deleteBg, posColors.deleteIcon),
      MasterActionVariant.cancel => (posColors.cancelBg, posColors.cancelIcon),
      MasterActionVariant.exit => (posColors.exitBg, posColors.exitContent),
    };
  }

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final textTheme = Theme.of(context).textTheme;
    final isEnabled = onPressed != null;
    final (bgColor, iconColor) = _paletteFor(posColors);
    final borderRadius = BorderRadius.circular(AppSizes.radiusCard);

    final effectiveBg = isEnabled ? bgColor : bgColor.withValues(alpha: 0.45);
    final effectiveIcon =
        isEnabled ? iconColor : iconColor.withValues(alpha: 0.4);
    final effectiveText = variant == MasterActionVariant.exit
        ? (isEnabled
            ? posColors.exitContent
            : posColors.exitContent.withValues(alpha: 0.45))
        : (isEnabled
            ? posColors.cardContent
            : posColors.cardContent.withValues(alpha: 0.4));

    if (compactHorizontal) {
      return SizedBox(
        width: AppSizes.masterActionButtonWidth,
        height: AppSizes.masterExitButtonHeight,
        child: Material(
          color: effectiveBg,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius,
            side: BorderSide(
              color: effectiveIcon.withValues(alpha: isEnabled ? 0.35 : 0.15),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            borderRadius: borderRadius,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.spaceLg,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 20, color: effectiveIcon),
                  const SizedBox(width: AppSizes.spaceMd),
                  Text(
                    '$label [$shortcut]',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      color: effectiveText,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      width: AppSizes.masterActionButtonWidth,
      height: AppSizes.masterActionButtonHeight,
      child: Material(
        color: effectiveBg,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: BorderSide(
            color: effectiveIcon.withValues(alpha: isEnabled ? 0.25 : 0.1),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          borderRadius: borderRadius,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.spaceLg,
              vertical: AppSizes.spaceXs,
            ),
            child: Row(
              children: [
                Icon(icon, size: 30, color: effectiveIcon),
                const SizedBox(width: AppSizes.spaceMd),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyMedium?.copyWith(
                          color: effectiveText,
                          fontWeight: FontWeight.w700,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '[$shortcut]',
                        maxLines: 1,
                        style: textTheme.bodySmall?.copyWith(
                          color: effectiveText,
                          fontWeight: FontWeight.w600,
                          height: 1.1,
                        ),
                      ),
                    ],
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
