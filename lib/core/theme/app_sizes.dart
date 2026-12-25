/// Central layout, spacing, radius, and typography size tokens.
abstract final class AppSizes {
  // Spacing
  static const double spaceXs = 4;
  static const double spaceSm = 6;
  static const double spaceMd = 8;
  static const double spaceLg = 12;
  static const double spaceXl = 16;
  static const double spaceXxl = 24;

  // Radii
  static const double radiusSm = 6;
  static const double radiusCard = 10;

  // Top menu bar
  static const double topMenuHeight = 52;
  static const double topMenuFontSize = 15;
  static const double topMenuItemPaddingH = 14;
  static const double topMenuDividerWidth = 1;
  static const double topMenuDividerHeight = 20;

  // Toolbar
  static const double toolbarPadding = 8;
  static const double toolbarGap = 8;

  // Brand card
  static const double brandCardMinWidth = 208;
  static const double brandCardHeight = 96;
  static const double brandCardPaddingH = 14;
  static const double brandCardPaddingV = 12;
  static const double brandIconSize = 36;
  static const double brandTitleFontSize = 20;
  static const double brandSubtitleFontSize = 12;

  // Action card (exact 96 x 96 on desktop/tablet)
  static const double actionCardWidth = 96;
  static const double actionCardHeight = 96;
  static const double actionCardBorderWidth = 1;
  static const double actionCardSelectedBorderWidth = 1.5;
  static const double actionCardPaddingH = 4;
  static const double actionCardIconSize = 34;
  static const double actionCardIconLabelGap = 6;
  static const double actionCardLabelHeight = 34;
  static const double actionCardLabelFontSize = 13;
  static const double actionCardLabelLineHeight = 1.15;

  // Soft blue card shadow
  static const double cardShadowBlur = 6;
  static const double cardShadowOffsetY = 2;

  // Interaction & animation (kept under 150 ms per POS performance rules)
  static const Duration quickTransition = Duration(milliseconds: 120);

  // Text scale bounds inside fixed-size cards to prevent overflow
  static const double cardMinTextScale = 0.9;
  static const double cardMaxTextScale = 1.08;
  static const double brandMaxTextScale = 1.15;

  // General state icons / touch targets
  static const double stateIconSize = 48;
  static const double minTouchTarget = 48;
  static const double mobileDrawerWidth = 280;

  // Master screens
  static const double masterCardRadius = 12;
  static const double masterTitleBarHeight = 52;
  static const double masterFieldLabelWidth = 144;
  static const double masterFieldHeight = 38;
  static const double masterFieldIconSize = 20;
  static const double masterFieldRadius = 6;
  static const double masterActionButtonWidth = 148;
  static const double masterActionButtonHeight = 52;
  static const double masterActionColumnWidth = 172;
  static const double masterBottomBarHeight = 58;
  static const double masterLookupWidth = 300;
  static const double masterLookupDockBreakpoint = 980;
  static const double masterLookupRowHeight = 38;
  static const double masterNavButtonHeight = 40;
  static const double masterExitButtonHeight = 42;
}
