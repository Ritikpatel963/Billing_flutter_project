import 'package:material_ui/material_ui.dart';

import '../../theme/app_sizes.dart';
import '../../utils/responsive.dart';
import '../../../data/models/menu_action.dart';
import 'action_card.dart';
import 'brand_card.dart';

/// Mobile layout showing the brand banner and an equal-square grid of action cards.
class MobileActionGrid extends StatelessWidget {
  const MobileActionGrid({
    super.key,
    required this.actions,
    required this.selectedActionId,
    required this.onActionTap,
    this.onBrandTap,
  });

  final List<MenuAction> actions;
  final String? selectedActionId;
  final ValueChanged<MenuAction> onActionTap;
  final VoidCallback? onBrandTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = Responsive.mobileGridColumns(constraints.maxWidth);

        return CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSizes.toolbarPadding,
                AppSizes.toolbarPadding,
                AppSizes.toolbarPadding,
                0,
              ),
              sliver: SliverToBoxAdapter(
                child: BrandCard(expand: true, onTap: onBrandTap),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(AppSizes.toolbarPadding),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: AppSizes.toolbarGap,
                  mainAxisSpacing: AppSizes.toolbarGap,
                  childAspectRatio: 1.0,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final action = actions[index];
                    return ActionCard(
                      key: ValueKey(action.id),
                      action: action,
                      selected: action.id == selectedActionId,
                      expand: true,
                      onTap: () => onActionTap(action),
                    );
                  },
                  childCount: actions.length,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
