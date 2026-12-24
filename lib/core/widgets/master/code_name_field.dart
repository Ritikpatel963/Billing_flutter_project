import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';

/// Reusable master form field with leading icon, label, ID box, optional `?` lookup button,
/// and adjacent read-only name display box.
class CodeNameField extends StatelessWidget {
  const CodeNameField({
    super.key,
    required this.icon,
    required this.label,
    required this.codeController,
    required this.nameController,
    this.labelWidth = AppSizes.masterFieldLabelWidth,
    this.codeWidth = 76,
    this.readOnly = false,
    this.onCodeChanged,
    this.onLookup,
    this.errorText,
  });

  final IconData icon;
  final String label;
  final TextEditingController codeController;
  final TextEditingController nameController;
  final double labelWidth;
  final double codeWidth;
  final bool readOnly;
  final ValueChanged<String>? onCodeChanged;
  final VoidCallback? onLookup;
  final String? errorText;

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
        SizedBox(
          width: codeWidth,
          height: AppSizes.masterFieldHeight,
          child: TextField(
            controller: codeController,
            readOnly: readOnly,
            onChanged: onCodeChanged,
            textAlignVertical: TextAlignVertical.center,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              isDense: true,
              errorText: errorText,
              filled: true,
              fillColor: readOnly
                  ? posColors.fieldReadOnlyBackground
                  : posColors.fieldBackground,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSizes.spaceMd,
                vertical: 10,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.masterFieldRadius),
                borderSide: BorderSide(color: posColors.fieldBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.masterFieldRadius),
                borderSide: BorderSide(
                  color: readOnly ? posColors.fieldBorder : posColors.accent,
                  width: readOnly ? 1 : 1.5,
                ),
              ),
            ),
          ),
        ),
        if (onLookup != null) ...[
          const SizedBox(width: AppSizes.spaceSm),
          SizedBox(
            width: 34,
            height: AppSizes.masterFieldHeight,
            child: Material(
              color: posColors.softBlueBar,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(AppSizes.masterFieldRadius),
                side: BorderSide(color: posColors.fieldBorder),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onLookup,
                hoverColor: posColors.cardHoverBackground,
                child: Center(
                  child: Text(
                    '?',
                    style: textTheme.bodyMedium?.copyWith(
                      color: posColors.cardContent,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
        const SizedBox(width: AppSizes.spaceSm),
        Expanded(
          child: SizedBox(
            height: AppSizes.masterFieldHeight,
            child: TextField(
              controller: nameController,
              readOnly: true,
              textAlignVertical: TextAlignVertical.center,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: posColors.fieldReadOnlyBackground,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.spaceLg,
                  vertical: 10,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(AppSizes.masterFieldRadius),
                  borderSide: BorderSide(color: posColors.fieldBorder),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(AppSizes.masterFieldRadius),
                  borderSide: BorderSide(color: posColors.fieldBorder),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
