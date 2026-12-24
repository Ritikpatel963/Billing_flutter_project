import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';
import 'app_data_table.dart';

/// Docked or slide-over lookup card featuring a dark blue header, Esc pill, close icon, and data table.
class LookupPanel extends StatelessWidget {
  const LookupPanel({
    super.key,
    this.title = 'LOOK-UP',
    required this.columns,
    required this.rows,
    required this.selectedId,
    required this.onSelect,
    this.onConfirm,
    required this.onClose,
    this.emptyMessage = 'No records available.',
    this.autofocus = false,
  });

  final String title;
  final List<AppDataColumn> columns;
  final List<AppDataRow> rows;
  final String? selectedId;
  final ValueChanged<String> onSelect;
  final ValueChanged<String>? onConfirm;
  final VoidCallback onClose;
  final String emptyMessage;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSizes.masterCardRadius),
        border: Border.all(color: posColors.cardBorder),
        boxShadow: [
          BoxShadow(
            color: posColors.cardShadow,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: AppSizes.masterTitleBarHeight,
            color: posColors.headerBackground,
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.spaceLg),
            child: Row(
              children: [
                Icon(Icons.search_rounded, color: posColors.onHeader, size: 22),
                const SizedBox(width: AppSizes.spaceMd),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleSmall?.copyWith(
                      color: posColors.onHeader,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
                Material(
                  color: posColors.onHeader,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                  child: InkWell(
                    onTap: onClose,
                    borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.spaceMd,
                        vertical: AppSizes.spaceXs,
                      ),
                      child: Text(
                        'Esc',
                        style: textTheme.bodySmall?.copyWith(
                          color: posColors.headerBackground,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSizes.spaceXs),
                IconButton(
                  onPressed: onClose,
                  icon: Icon(
                    Icons.close_rounded,
                    color: posColors.onHeader,
                    size: 20,
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ),
          Expanded(
            child: AppDataTable(
              columns: columns,
              rows: rows,
              selectedId: selectedId,
              onSelect: onSelect,
              onConfirm: onConfirm,
              emptyMessage: emptyMessage,
              autofocus: autofocus,
            ),
          ),
        ],
      ),
    );
  }
}
