import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../utils/responsive.dart';

/// Responsive outer shell: top menu + toolbar on tablet/desktop, AppBar + Drawer on mobile.
class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.mobileTitle,
    required this.topMenuBar,
    required this.toolbar,
    required this.drawer,
    required this.desktopBody,
    required this.mobileBody,
  });

  final String mobileTitle;
  final Widget topMenuBar;
  final Widget toolbar;
  final Widget drawer;
  final Widget desktopBody;
  final Widget mobileBody;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = Responsive.isMobile(constraints.maxWidth);

        if (isMobile) {
          return Scaffold(
            backgroundColor: posColors.pageBackground,
            appBar: AppBar(title: Text(mobileTitle)),
            drawer: drawer,
            body: SafeArea(child: mobileBody),
          );
        }

        return Scaffold(
          backgroundColor: posColors.pageBackground,
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                topMenuBar,
                toolbar,
                Expanded(child: desktopBody),
              ],
            ),
          ),
        );
      },
    );
  }
}
