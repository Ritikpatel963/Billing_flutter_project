import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';

/// Reusable master form row with leading icon, fixed-width label, and themed input box.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.icon,
    required this.label,
    required this.controller,
    this.labelWidth = AppSizes.masterFieldLabelWidth,
    this.errorText,
    this.readOnly = false,
    this.obscureText = false,
    this.maxLines = 1,
    this.required = false,
    this.fieldWidth,
    this.hintText,
    this.keyboardType,
    this.inputFormatters,
    this.focusNode,
    this.onChanged,
    this.onSubmitted,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final TextEditingController controller;
  final double labelWidth;
  final String? errorText;
  final bool readOnly;
  final bool obscureText;
  final int maxLines;
  final bool required;
  final double? fieldWidth;
  final String? hintText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? trailing;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscured;

  @override
  void initState() {
    super.initState();
    _obscured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isMultiline = widget.maxLines > 1;

    final suffix = widget.obscureText
        ? IconButton(
            onPressed: () => setState(() => _obscured = !_obscured),
            icon: Icon(
              _obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
              size: 18,
              color: posColors.cardContent,
            ),
            visualDensity: VisualDensity.compact,
          )
        : widget.trailing;

    final input = TextField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      readOnly: widget.readOnly,
      obscureText: widget.obscureText && _obscured,
      minLines: isMultiline ? widget.maxLines : 1,
      maxLines: isMultiline ? widget.maxLines : 1,
      keyboardType: widget.keyboardType,
      inputFormatters: widget.inputFormatters,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      style: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurface,
        fontWeight: FontWeight.w600,
      ),
      decoration: InputDecoration(
        isDense: true,
        hintText: widget.hintText,
        errorText: widget.errorText,
        filled: true,
        fillColor: widget.readOnly
            ? posColors.fieldReadOnlyBackground
            : posColors.fieldBackground,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSizes.spaceLg,
          vertical: isMultiline ? AppSizes.spaceMd : AppSizes.spaceMd,
        ),
        suffixIcon: suffix,
        suffixIconConstraints: const BoxConstraints(
          minWidth: 36,
          minHeight: 34,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.masterFieldRadius),
          borderSide: BorderSide(color: posColors.fieldBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.masterFieldRadius),
          borderSide: BorderSide(
            color: widget.readOnly ? posColors.fieldBorder : posColors.accent,
            width: widget.readOnly ? 1 : 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.masterFieldRadius),
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.masterFieldRadius),
          borderSide: BorderSide(color: colorScheme.error, width: 1.5),
        ),
      ),
    );

    return Row(
      crossAxisAlignment:
          isMultiline ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.only(top: isMultiline ? AppSizes.spaceMd : 0),
          child: SizedBox(
            width: widget.labelWidth,
            child: Row(
              children: [
                Icon(
                  widget.icon,
                  size: AppSizes.masterFieldIconSize,
                  color: posColors.cardContent,
                ),
                const SizedBox(width: AppSizes.spaceMd),
                Expanded(
                  child: Text(
                    widget.required ? '${widget.label} * :' : '${widget.label} :',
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
        ),
        const SizedBox(width: AppSizes.spaceMd),
        if (widget.fieldWidth != null)
          Flexible(
            child: SizedBox(
              width: widget.fieldWidth,
              child: input,
            ),
          )
        else
          Expanded(child: input),
      ],
    );
  }
}
