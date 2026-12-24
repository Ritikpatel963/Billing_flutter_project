import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';

/// Date field formatted as `dd/MM/yyyy` with an integrated Material date picker.
class AppDateField extends StatelessWidget {
  const AppDateField({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
    this.labelWidth = AppSizes.masterFieldLabelWidth,
    this.fieldWidth = 200,
    this.readOnly = false,
  });

  final IconData icon;
  final String label;
  final DateTime value;
  final ValueChanged<DateTime> onChanged;
  final double labelWidth;
  final double fieldWidth;
  final bool readOnly;

  static final DateFormat _format = DateFormat('dd/MM/yyyy');

  Future<void> _pickDate(BuildContext context) async {
    if (readOnly) return;
    final picked = await showDatePicker(
      context: context,
      initialDate: value.toLocal(),
      firstDate: DateTime(1990),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      onChanged(DateTime.utc(picked.year, picked.month, picked.day));
    }
  }

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final displayText = _format.format(value.toLocal());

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
                  '$label :',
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
        Flexible(
          child: SizedBox(
            width: fieldWidth,
            height: AppSizes.masterFieldHeight,
            child: Material(
              color: readOnly
                  ? posColors.fieldReadOnlyBackground
                  : posColors.fieldBackground,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(AppSizes.masterFieldRadius),
                side: BorderSide(color: posColors.fieldBorder),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: readOnly ? null : () => _pickDate(context),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.spaceLg,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          displayText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.calendar_month_outlined,
                        size: 18,
                        color: readOnly
                            ? colorScheme.onSurfaceVariant
                            : posColors.accent,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
