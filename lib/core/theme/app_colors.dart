import 'package:material_ui/material_ui.dart';

/// Raw brand palette from the SmartServ POS design specification.
abstract final class AppPalette {
  static const Color primaryHeader = Color(0xFF123B70);
  static const Color primaryAccent = Color(0xFF1769D2);
  static const Color pageBackground = Color(0xFFF3F7FC);
  static const Color formBackground = Color(0xFFFFFFFF);
  static const Color toolbarBackground = Color(0xFFDCEBFF);
  static const Color actionCardBackground = Color(0xFFF2F7FF);
  static const Color actionCardBorder = Color(0xFFC9DCF5);
  static const Color cardContent = Color(0xFF0B3A75);
  static const Color logoCart = Color(0xFFFFC928);
  static const Color white = Color(0xFFFFFFFF);

  // Master screen light palette
  static const Color softBlueBar = Color(0xFFE3EEFD);
  static const Color fieldBorder = Color(0xFFB8CCE8);
  static const Color selectedRow = Color(0xFFA9D2FA);
  static const Color addBg = Color(0xFFE4F6E8);
  static const Color addIcon = Color(0xFF1E9E3E);
  static const Color editBg = Color(0xFFE3EEFD);
  static const Color editIcon = Color(0xFF1769D2);
  static const Color saveBg = Color(0xFFECE4FB);
  static const Color saveIcon = Color(0xFF6A3FC4);
  static const Color deleteBg = Color(0xFFFFF0D6);
  static const Color deleteIcon = Color(0xFFF57C00);
  static const Color cancelBg = Color(0xFFFDE4E4);
  static const Color cancelIcon = Color(0xFFE53935);
  static const Color exitBg = Color(0xFFFFE8A3);
  static const Color exitContent = Color(0xFF4A3600);

  // Dark theme counterparts derived from the same brand hues.
  static const Color darkHeader = Color(0xFF0D284C);
  static const Color darkAccent = Color(0xFF5FA3F5);
  static const Color darkPageBackground = Color(0xFF0B1422);
  static const Color darkSurface = Color(0xFF132033);
  static const Color darkToolbarBackground = Color(0xFF102038);
  static const Color darkActionCardBackground = Color(0xFF182C4A);
  static const Color darkActionCardBorder = Color(0xFF2B4A75);
  static const Color darkCardContent = Color(0xFFE6F0FF);
  static const Color darkSoftBlueBar = Color(0xFF172B47);
  static const Color darkFieldBorder = Color(0xFF355685);
  static const Color darkSelectedRow = Color(0xFF234D7E);
  static const Color darkAddBg = Color(0xFF163826);
  static const Color darkAddIcon = Color(0xFF5BD77A);
  static const Color darkEditBg = Color(0xFF163254);
  static const Color darkEditIcon = Color(0xFF64A9FF);
  static const Color darkSaveBg = Color(0xFF2B214A);
  static const Color darkSaveIcon = Color(0xFFB594F9);
  static const Color darkDeleteBg = Color(0xFF3E2A12);
  static const Color darkDeleteIcon = Color(0xFFFFAD47);
  static const Color darkCancelBg = Color(0xFF411E22);
  static const Color darkCancelIcon = Color(0xFFFF7A7A);
  static const Color darkExitBg = Color(0xFF4A3A10);
  static const Color darkExitContent = Color(0xFFFFE494);
}

/// Semantic theme extension so widgets stay theme-aware with zero hardcoded colors.
@immutable
class PosColors extends ThemeExtension<PosColors> {
  const PosColors({
    required this.headerBackground,
    required this.onHeader,
    required this.headerDivider,
    required this.headerSelectedBackground,
    required this.headerHoverBackground,
    required this.toolbarBackground,
    required this.pageBackground,
    required this.cardBackground,
    required this.cardBorder,
    required this.cardHoverBorder,
    required this.cardHoverBackground,
    required this.cardContent,
    required this.cardShadow,
    required this.brandBackground,
    required this.brandIcon,
    required this.onBrand,
    required this.onBrandMuted,
    required this.accent,
    required this.softBlueBar,
    required this.fieldBackground,
    required this.fieldReadOnlyBackground,
    required this.fieldBorder,
    required this.selectedRow,
    required this.addBg,
    required this.addIcon,
    required this.editBg,
    required this.editIcon,
    required this.saveBg,
    required this.saveIcon,
    required this.deleteBg,
    required this.deleteIcon,
    required this.cancelBg,
    required this.cancelIcon,
    required this.exitBg,
    required this.exitContent,
  });

  final Color headerBackground;
  final Color onHeader;
  final Color headerDivider;
  final Color headerSelectedBackground;
  final Color headerHoverBackground;
  final Color toolbarBackground;
  final Color pageBackground;
  final Color cardBackground;
  final Color cardBorder;
  final Color cardHoverBorder;
  final Color cardHoverBackground;
  final Color cardContent;
  final Color cardShadow;
  final Color brandBackground;
  final Color brandIcon;
  final Color onBrand;
  final Color onBrandMuted;
  final Color accent;
  final Color softBlueBar;
  final Color fieldBackground;
  final Color fieldReadOnlyBackground;
  final Color fieldBorder;
  final Color selectedRow;
  final Color addBg;
  final Color addIcon;
  final Color editBg;
  final Color editIcon;
  final Color saveBg;
  final Color saveIcon;
  final Color deleteBg;
  final Color deleteIcon;
  final Color cancelBg;
  final Color cancelIcon;
  final Color exitBg;
  final Color exitContent;

  static const PosColors light = PosColors(
    headerBackground: AppPalette.primaryHeader,
    onHeader: AppPalette.white,
    headerDivider: Color(0x55FFFFFF),
    headerSelectedBackground: Color(0x33FFFFFF),
    headerHoverBackground: Color(0x1FFFFFFF),
    toolbarBackground: AppPalette.toolbarBackground,
    pageBackground: AppPalette.pageBackground,
    cardBackground: AppPalette.actionCardBackground,
    cardBorder: AppPalette.actionCardBorder,
    cardHoverBorder: AppPalette.primaryAccent,
    cardHoverBackground: Color(0xFFE6F0FF),
    cardContent: AppPalette.cardContent,
    cardShadow: Color(0x24123B70),
    brandBackground: AppPalette.primaryHeader,
    brandIcon: AppPalette.logoCart,
    onBrand: AppPalette.white,
    onBrandMuted: Color(0xE6FFFFFF),
    accent: AppPalette.primaryAccent,
    softBlueBar: AppPalette.softBlueBar,
    fieldBackground: AppPalette.formBackground,
    fieldReadOnlyBackground: Color(0xFFF6F9FE),
    fieldBorder: AppPalette.fieldBorder,
    selectedRow: AppPalette.selectedRow,
    addBg: AppPalette.addBg,
    addIcon: AppPalette.addIcon,
    editBg: AppPalette.editBg,
    editIcon: AppPalette.editIcon,
    saveBg: AppPalette.saveBg,
    saveIcon: AppPalette.saveIcon,
    deleteBg: AppPalette.deleteBg,
    deleteIcon: AppPalette.deleteIcon,
    cancelBg: AppPalette.cancelBg,
    cancelIcon: AppPalette.cancelIcon,
    exitBg: AppPalette.exitBg,
    exitContent: AppPalette.exitContent,
  );

  static const PosColors dark = PosColors(
    headerBackground: AppPalette.darkHeader,
    onHeader: AppPalette.white,
    headerDivider: Color(0x44FFFFFF),
    headerSelectedBackground: Color(0x38FFFFFF),
    headerHoverBackground: Color(0x20FFFFFF),
    toolbarBackground: AppPalette.darkToolbarBackground,
    pageBackground: AppPalette.darkPageBackground,
    cardBackground: AppPalette.darkActionCardBackground,
    cardBorder: AppPalette.darkActionCardBorder,
    cardHoverBorder: AppPalette.darkAccent,
    cardHoverBackground: Color(0xFF1F385E),
    cardContent: AppPalette.darkCardContent,
    cardShadow: Color(0x4D000000),
    brandBackground: AppPalette.primaryHeader,
    brandIcon: AppPalette.logoCart,
    onBrand: AppPalette.white,
    onBrandMuted: Color(0xE6FFFFFF),
    accent: AppPalette.darkAccent,
    softBlueBar: AppPalette.darkSoftBlueBar,
    fieldBackground: Color(0xFF0E1B2D),
    fieldReadOnlyBackground: Color(0xFF13243B),
    fieldBorder: AppPalette.darkFieldBorder,
    selectedRow: AppPalette.darkSelectedRow,
    addBg: AppPalette.darkAddBg,
    addIcon: AppPalette.darkAddIcon,
    editBg: AppPalette.darkEditBg,
    editIcon: AppPalette.darkEditIcon,
    saveBg: AppPalette.darkSaveBg,
    saveIcon: AppPalette.darkSaveIcon,
    deleteBg: AppPalette.darkDeleteBg,
    deleteIcon: AppPalette.darkDeleteIcon,
    cancelBg: AppPalette.darkCancelBg,
    cancelIcon: AppPalette.darkCancelIcon,
    exitBg: AppPalette.darkExitBg,
    exitContent: AppPalette.darkExitContent,
  );

  @override
  PosColors copyWith({
    Color? headerBackground,
    Color? onHeader,
    Color? headerDivider,
    Color? headerSelectedBackground,
    Color? headerHoverBackground,
    Color? toolbarBackground,
    Color? pageBackground,
    Color? cardBackground,
    Color? cardBorder,
    Color? cardHoverBorder,
    Color? cardHoverBackground,
    Color? cardContent,
    Color? cardShadow,
    Color? brandBackground,
    Color? brandIcon,
    Color? onBrand,
    Color? onBrandMuted,
    Color? accent,
    Color? softBlueBar,
    Color? fieldBackground,
    Color? fieldReadOnlyBackground,
    Color? fieldBorder,
    Color? selectedRow,
    Color? addBg,
    Color? addIcon,
    Color? editBg,
    Color? editIcon,
    Color? saveBg,
    Color? saveIcon,
    Color? deleteBg,
    Color? deleteIcon,
    Color? cancelBg,
    Color? cancelIcon,
    Color? exitBg,
    Color? exitContent,
  }) {
    return PosColors(
      headerBackground: headerBackground ?? this.headerBackground,
      onHeader: onHeader ?? this.onHeader,
      headerDivider: headerDivider ?? this.headerDivider,
      headerSelectedBackground:
          headerSelectedBackground ?? this.headerSelectedBackground,
      headerHoverBackground:
          headerHoverBackground ?? this.headerHoverBackground,
      toolbarBackground: toolbarBackground ?? this.toolbarBackground,
      pageBackground: pageBackground ?? this.pageBackground,
      cardBackground: cardBackground ?? this.cardBackground,
      cardBorder: cardBorder ?? this.cardBorder,
      cardHoverBorder: cardHoverBorder ?? this.cardHoverBorder,
      cardHoverBackground: cardHoverBackground ?? this.cardHoverBackground,
      cardContent: cardContent ?? this.cardContent,
      cardShadow: cardShadow ?? this.cardShadow,
      brandBackground: brandBackground ?? this.brandBackground,
      brandIcon: brandIcon ?? this.brandIcon,
      onBrand: onBrand ?? this.onBrand,
      onBrandMuted: onBrandMuted ?? this.onBrandMuted,
      accent: accent ?? this.accent,
      softBlueBar: softBlueBar ?? this.softBlueBar,
      fieldBackground: fieldBackground ?? this.fieldBackground,
      fieldReadOnlyBackground:
          fieldReadOnlyBackground ?? this.fieldReadOnlyBackground,
      fieldBorder: fieldBorder ?? this.fieldBorder,
      selectedRow: selectedRow ?? this.selectedRow,
      addBg: addBg ?? this.addBg,
      addIcon: addIcon ?? this.addIcon,
      editBg: editBg ?? this.editBg,
      editIcon: editIcon ?? this.editIcon,
      saveBg: saveBg ?? this.saveBg,
      saveIcon: saveIcon ?? this.saveIcon,
      deleteBg: deleteBg ?? this.deleteBg,
      deleteIcon: deleteIcon ?? this.deleteIcon,
      cancelBg: cancelBg ?? this.cancelBg,
      cancelIcon: cancelIcon ?? this.cancelIcon,
      exitBg: exitBg ?? this.exitBg,
      exitContent: exitContent ?? this.exitContent,
    );
  }

  @override
  PosColors lerp(covariant ThemeExtension<PosColors>? other, double t) {
    if (other is! PosColors) return this;
    return PosColors(
      headerBackground:
          Color.lerp(headerBackground, other.headerBackground, t) ??
              headerBackground,
      onHeader: Color.lerp(onHeader, other.onHeader, t) ?? onHeader,
      headerDivider:
          Color.lerp(headerDivider, other.headerDivider, t) ?? headerDivider,
      headerSelectedBackground: Color.lerp(
            headerSelectedBackground,
            other.headerSelectedBackground,
            t,
          ) ??
          headerSelectedBackground,
      headerHoverBackground:
          Color.lerp(headerHoverBackground, other.headerHoverBackground, t) ??
              headerHoverBackground,
      toolbarBackground:
          Color.lerp(toolbarBackground, other.toolbarBackground, t) ??
              toolbarBackground,
      pageBackground:
          Color.lerp(pageBackground, other.pageBackground, t) ?? pageBackground,
      cardBackground:
          Color.lerp(cardBackground, other.cardBackground, t) ?? cardBackground,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t) ?? cardBorder,
      cardHoverBorder:
          Color.lerp(cardHoverBorder, other.cardHoverBorder, t) ??
              cardHoverBorder,
      cardHoverBackground:
          Color.lerp(cardHoverBackground, other.cardHoverBackground, t) ??
              cardHoverBackground,
      cardContent: Color.lerp(cardContent, other.cardContent, t) ?? cardContent,
      cardShadow: Color.lerp(cardShadow, other.cardShadow, t) ?? cardShadow,
      brandBackground:
          Color.lerp(brandBackground, other.brandBackground, t) ??
              brandBackground,
      brandIcon: Color.lerp(brandIcon, other.brandIcon, t) ?? brandIcon,
      onBrand: Color.lerp(onBrand, other.onBrand, t) ?? onBrand,
      onBrandMuted:
          Color.lerp(onBrandMuted, other.onBrandMuted, t) ?? onBrandMuted,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      softBlueBar: Color.lerp(softBlueBar, other.softBlueBar, t) ?? softBlueBar,
      fieldBackground:
          Color.lerp(fieldBackground, other.fieldBackground, t) ??
              fieldBackground,
      fieldReadOnlyBackground: Color.lerp(
            fieldReadOnlyBackground,
            other.fieldReadOnlyBackground,
            t,
          ) ??
          fieldReadOnlyBackground,
      fieldBorder: Color.lerp(fieldBorder, other.fieldBorder, t) ?? fieldBorder,
      selectedRow: Color.lerp(selectedRow, other.selectedRow, t) ?? selectedRow,
      addBg: Color.lerp(addBg, other.addBg, t) ?? addBg,
      addIcon: Color.lerp(addIcon, other.addIcon, t) ?? addIcon,
      editBg: Color.lerp(editBg, other.editBg, t) ?? editBg,
      editIcon: Color.lerp(editIcon, other.editIcon, t) ?? editIcon,
      saveBg: Color.lerp(saveBg, other.saveBg, t) ?? saveBg,
      saveIcon: Color.lerp(saveIcon, other.saveIcon, t) ?? saveIcon,
      deleteBg: Color.lerp(deleteBg, other.deleteBg, t) ?? deleteBg,
      deleteIcon: Color.lerp(deleteIcon, other.deleteIcon, t) ?? deleteIcon,
      cancelBg: Color.lerp(cancelBg, other.cancelBg, t) ?? cancelBg,
      cancelIcon: Color.lerp(cancelIcon, other.cancelIcon, t) ?? cancelIcon,
      exitBg: Color.lerp(exitBg, other.exitBg, t) ?? exitBg,
      exitContent: Color.lerp(exitContent, other.exitContent, t) ?? exitContent,
    );
  }
}

extension PosColorsContext on BuildContext {
  PosColors get posColors =>
      Theme.of(this).extension<PosColors>() ?? PosColors.light;
}
