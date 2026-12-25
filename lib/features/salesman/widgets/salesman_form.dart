import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/master/app_date_field.dart';
import '../../../core/widgets/master/app_text_field.dart';
import '../../../core/widgets/master/record_id_bar.dart';

/// Pure presentation form body for Salesman Master using clean paired rows on wide screens.
class SalesmanForm extends StatelessWidget {
  const SalesmanForm({
    super.key,
    required this.idController,
    required this.nameController,
    required this.passwordController,
    required this.addressController,
    required this.phoneController,
    required this.commissionController,
    required this.salaryController,
    required this.underIdController,
    required this.underNameController,
    required this.dateOfJoin,
    required this.readOnly,
    required this.idReadOnly,
    required this.nameError,
    required this.nameFocusNode,
    required this.onLookup,
    required this.onDateChanged,
    required this.onNameChanged,
    required this.onUnderIdChanged,
  });

  final TextEditingController idController;
  final TextEditingController nameController;
  final TextEditingController passwordController;
  final TextEditingController addressController;
  final TextEditingController phoneController;
  final TextEditingController commissionController;
  final TextEditingController salaryController;
  final TextEditingController underIdController;
  final TextEditingController underNameController;
  final DateTime dateOfJoin;
  final bool readOnly;
  final bool idReadOnly;
  final String? nameError;
  final FocusNode nameFocusNode;
  final VoidCallback onLookup;
  final ValueChanged<DateTime> onDateChanged;
  final ValueChanged<String> onNameChanged;
  final ValueChanged<String> onUnderIdChanged;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final useTwoColumns = constraints.maxWidth >= 660;

        final passwordField = AppTextField(
          icon: Icons.lock_rounded,
          label: 'Password',
          controller: passwordController,
          readOnly: readOnly,
          obscureText: true,
        );

        final dateField = AppDateField(
          icon: Icons.calendar_month_rounded,
          label: 'Date of Join',
          value: dateOfJoin,
          readOnly: readOnly,
          fieldWidth: double.infinity,
          onChanged: onDateChanged,
        );

        final addressField = AppTextField(
          icon: Icons.location_on_rounded,
          label: 'Address',
          controller: addressController,
          readOnly: readOnly,
          maxLines: 3,
        );

        final phoneField = AppTextField(
          icon: Icons.phone_rounded,
          label: 'Phone no.',
          controller: phoneController,
          readOnly: readOnly,
          keyboardType: TextInputType.phone,
        );

        final commissionField = AppTextField(
          icon: Icons.percent_rounded,
          label: 'Commission %',
          controller: commissionController,
          readOnly: readOnly,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        );

        final salaryField = AppTextField(
          icon: Icons.savings_rounded,
          label: 'Salary',
          controller: salaryController,
          readOnly: readOnly,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
          ],
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RecordIdBar(
              label: 'Salesman Id',
              controller: idController,
              readOnly: idReadOnly,
              onLookup: onLookup,
            ),
            const SizedBox(height: AppSizes.spaceLg),
            AppTextField(
              icon: Icons.person_rounded,
              label: 'Name',
              controller: nameController,
              focusNode: nameFocusNode,
              readOnly: readOnly,
              required: true,
              errorText: nameError,
              onChanged: onNameChanged,
            ),
            const SizedBox(height: AppSizes.spaceLg),
            if (useTwoColumns) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: passwordField),
                  const SizedBox(width: AppSizes.spaceXl),
                  Expanded(child: dateField),
                ],
              ),
              const SizedBox(height: AppSizes.spaceLg),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: addressField),
                  const SizedBox(width: AppSizes.spaceXl),
                  Expanded(child: phoneField),
                ],
              ),
              const SizedBox(height: AppSizes.spaceLg),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: commissionField),
                  const SizedBox(width: AppSizes.spaceXl),
                  Expanded(child: salaryField),
                ],
              ),
            ] else ...[
              passwordField,
              const SizedBox(height: AppSizes.spaceLg),
              dateField,
              const SizedBox(height: AppSizes.spaceLg),
              addressField,
              const SizedBox(height: AppSizes.spaceLg),
              phoneField,
              const SizedBox(height: AppSizes.spaceLg),
              commissionField,
              const SizedBox(height: AppSizes.spaceLg),
              salaryField,
            ],
            const SizedBox(height: AppSizes.spaceLg),
            _UnderFieldRow(
              underIdController: underIdController,
              underNameController: underNameController,
              readOnly: readOnly,
              onUnderIdChanged: onUnderIdChanged,
            ),
          ],
        );
      },
    );
  }
}

class _UnderFieldRow extends StatelessWidget {
  const _UnderFieldRow({
    required this.underIdController,
    required this.underNameController,
    required this.readOnly,
    required this.onUnderIdChanged,
  });

  final TextEditingController underIdController;
  final TextEditingController underNameController;
  final bool readOnly;
  final ValueChanged<String> onUnderIdChanged;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: AppSizes.masterFieldLabelWidth,
          child: Row(
            children: [
              Icon(
                Icons.people_rounded,
                size: AppSizes.masterFieldIconSize,
                color: posColors.cardContent,
              ),
              const SizedBox(width: AppSizes.spaceMd),
              Expanded(
                child: Text(
                  'Under :',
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
          width: 110,
          child: TextField(
            controller: underIdController,
            readOnly: readOnly,
            onChanged: onUnderIdChanged,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              isDense: true,
              hintText: 'ID',
              filled: true,
              fillColor: readOnly
                  ? posColors.fieldReadOnlyBackground
                  : posColors.fieldBackground,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSizes.spaceLg,
                vertical: AppSizes.spaceMd,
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
        const SizedBox(width: AppSizes.spaceMd),
        Flexible(
          child: SizedBox(
            width: 260,
            child: TextField(
              controller: underNameController,
              readOnly: true,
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
                  vertical: AppSizes.spaceMd,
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
