import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';

/// Soft blue header strip displaying the record ID box and a `Lookup [F2]` button.
class RecordIdBar extends StatelessWidget {
  const RecordIdBar({
    super.key,
    required this.label,
    required this.controller,
    required this.onLookup,
    this.readOnly = true,
    this.lookupLabel = 'Lookup [F2]',
    this.idFieldWidth = 160,
  });

  final String label;
  final TextEditingController controller;
  final VoidCallback onLookup;
  final bool readOnly;
  final String lookupLabel;
  final double idFieldWidth;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.spaceLg,
        vertical: AppSizes.spaceMd,
      ),
      decoration: BoxDecoration(
        color: posColors.softBlueBar,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
      ),
      child: Wrap(
        spacing: AppSizes.spaceLg,
        runSpacing: AppSizes.spaceMd,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            '$label :',
            style: textTheme.titleSmall?.copyWith(
              color: posColors.cardContent,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            width: idFieldWidth,
            height: AppSizes.masterFieldHeight,
            child: TextField(
              controller: controller,
              readOnly: readOnly,
              textAlignVertical: TextAlignVertical.center,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: posColors.fieldBackground,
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
                  borderSide: BorderSide(color: posColors.accent),
                ),
              ),
            ),
          ),
          SizedBox(
            height: AppSizes.masterFieldHeight,
            child: FilledButton.icon(
              onPressed: onLookup,
              style: FilledButton.styleFrom(
                backgroundColor: posColors.accent,
                foregroundColor: posColors.onHeader,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.spaceXl,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppSizes.masterFieldRadius),
                ),
              ),
              icon: const Icon(Icons.search_rounded, size: 18),
              label: Text(
                lookupLabel,
                style: textTheme.bodyMedium?.copyWith(
                  color: posColors.onHeader,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
