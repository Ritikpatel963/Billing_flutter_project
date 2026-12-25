/// Screen size breakpoints for desktop, tablet, and mobile layouts.
enum DeviceLayout { mobile, tablet, desktop }

abstract final class Responsive {
  static const double desktopBreakpoint = 1100;
  static const double tabletBreakpoint = 600;
  static const double narrowMobileBreakpoint = 340;

  static DeviceLayout layoutForWidth(double width) {
    if (width >= desktopBreakpoint) return DeviceLayout.desktop;
    if (width >= tabletBreakpoint) return DeviceLayout.tablet;
    return DeviceLayout.mobile;
  }

  static bool isDesktop(double width) => width >= desktopBreakpoint;

  static bool isTablet(double width) =>
      width >= tabletBreakpoint && width < desktopBreakpoint;

  static bool isMobile(double width) => width < tabletBreakpoint;

  static int mobileGridColumns(double width) =>
      width < narrowMobileBreakpoint ? 2 : 3;
}
