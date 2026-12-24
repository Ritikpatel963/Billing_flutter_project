import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';

/// Reusable master dropdown row matching [AppTextField] styling with read-only view mode support.
class AppDropdownField<T> extends StatelessWidget {
  const AppDropdownField({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.items,
    required this.labelBuilder,
    required this.onChanged,
    this.labelWidth = AppSizes.masterFieldLabelWidth,
    this.fieldWidth = 96,
    this.readOnly = false,
  });

  final IconData icon;
  final String label;
  final T value;
  final List<T> items;
  final String Function(T item) labelBuilder;
  final ValueChanged<T> onChanged;
  final double labelWidth;
  final double fieldWidth;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: labelWidth,
          child: Row(
            children: [
              Icon(
                icon,
                size: AppSizes.masterFieldIconSize,
                color: posColors.cardContent,
              ),
              const SizedBox(width: AppSizes.spaceMd),
              Expanded(
                child: Text(
                  label.endsWith('?') ? label : '$label :',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    color: posColors.cardContent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSizes.spaceMd),
        Container(
          width: fieldWidth,
          height: AppSizes.masterFieldHeight,
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.spaceMd),
          decoration: BoxDecoration(
            color: readOnly
                ? posColors.fieldReadOnlyBackground
                : posColors.fieldBackground,
            borderRadius: BorderRadius.circular(AppSizes.masterFieldRadius),
            border: Border.all(color: posColors.fieldBorder),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              isExpanded: true,
              isDense: true,
              dropdownColor: colorScheme.surface,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: readOnly
                    ? colorScheme.onSurfaceVariant
                    : posColors.cardContent,
              ),
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
              items: [
                for (final item in items)
                  DropdownMenuItem<T>(
                    value: item,
                    child: Text(
                      labelBuilder(item),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: readOnly
                  ? null
                  : (selected) {
                      if (selected != null) onChanged(selected);
                    },
            ),
          ),
        ),
      ],
    );
  }
}
