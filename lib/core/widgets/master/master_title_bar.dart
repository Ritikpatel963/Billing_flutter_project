import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';

/// Dark blue header bar displayed at the top of Master screen cards.
class MasterTitleBar extends StatelessWidget {
  const MasterTitleBar({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      height: AppSizes.masterTitleBarHeight,
      width: double.infinity,
      color: posColors.headerBackground,
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.spaceXl),
      child: Row(
        children: [
          Icon(icon, color: posColors.onHeader, size: 28),
          const SizedBox(width: AppSizes.spaceLg),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleLarge?.copyWith(
              color: posColors.onHeader,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (subtitle != null && subtitle!.isNotEmpty) ...[
            const Spacer(),
            Flexible(
              child: Text(
                '— $subtitle',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(
                  color: posColors.onBrandMuted,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
