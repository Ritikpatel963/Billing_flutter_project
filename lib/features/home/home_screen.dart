import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

/// Home screen workspace rendered inside [PosShell] (persistent header lives in ShellRoute).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Remaining workspace area intentionally empty page background per design spec.
    return ColoredBox(color: context.posColors.pageBackground);
  }
}
