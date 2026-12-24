import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';
import '../../../data/models/top_menu_item.dart';
import 'menu_action_icon_mapper.dart';

/// Mobile navigation drawer displaying expandable POS menu categories and all submenu items.
class PosDrawer extends StatelessWidget {
  const PosDrawer({
    super.key,
    required this.items,
    required this.selectedId,
    required this.onSubItemTap,
  });

  final List<TopMenuItem> items;
  final String selectedId;
  final void Function(
    TopMenuItem menu,
    MenuSubItem subItem,
    MenuSubItem? parent,
  ) onSubItemTap;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Drawer(
      width: AppSizes.mobileDrawerWidth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: posColors.headerBackground,
            padding: const EdgeInsets.fromLTRB(
              AppSizes.spaceXl,
              AppSizes.spaceXxl,
              AppSizes.spaceXl,
              AppSizes.spaceXl,
            ),
            child: SafeArea(
              bottom: false,
              child: Row(
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    color: posColors.brandIcon,
                    size: AppSizes.brandIconSize,
                  ),
                  const SizedBox(width: AppSizes.spaceLg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'POS System',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleLarge?.copyWith(
                            color: posColors.onBrand,
                          ),
                        ),
                        Text(
                          'Smart Billing Solution',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            color: posColors.onBrandMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: AppSizes.spaceMd),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final menu = items[index];
                final isSelected = menu.id == selectedId;
                return ExpansionTile(
                  key: ValueKey(menu.id),
                  initiallyExpanded: isSelected,
                  shape: const Border(),
                  collapsedShape: const Border(),
                  title: Text(
                    menu.label,
                    style: textTheme.titleSmall?.copyWith(
                      color: isSelected
                          ? posColors.accent
                          : colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    '${menu.totalItemCount} options',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  children: [
                    for (final section in menu.sections) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSizes.spaceXl,
                          AppSizes.spaceMd,
                          AppSizes.spaceXl,
                          AppSizes.spaceXs,
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            section.title.toUpperCase(),
                            style: textTheme.bodySmall?.copyWith(
                              color: posColors.accent,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                      for (final subItem in section.items)
                        if (subItem.hasSubmenu)
                          ExpansionTile(
                            key: ValueKey(subItem.id),
                            shape: const Border(),
                            collapsedShape: const Border(),
                            tilePadding: const EdgeInsets.symmetric(
                              horizontal: AppSizes.spaceXl,
                            ),
                            leading: Icon(
                              mapMenuSubIcon(subItem.icon),
                              size: 18,
                              color: posColors.accent,
                            ),
                            title: Text(
                              subItem.label,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              '${subItem.children.length} options',
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            children: [
                              for (final child in subItem.children)
                                ListTile(
                                  key: ValueKey(child.id),
                                  dense: true,
                                  minTileHeight: AppSizes.minTouchTarget,
                                  contentPadding: const EdgeInsets.fromLTRB(
                                    AppSizes.spaceXxl + AppSizes.spaceLg,
                                    0,
                                    AppSizes.spaceXl,
                                    0,
                                  ),
                                  leading: Icon(
                                    mapMenuSubIcon(child.icon),
                                    size: 16,
                                    color: posColors.cardContent,
                                  ),
                                  title: Text(
                                    child.label,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: colorScheme.onSurface,
                                    ),
                                  ),
                                  onTap: () {
                                    Navigator.of(context).pop();
                                    onSubItemTap(menu, child, subItem);
                                  },
                                ),
                            ],
                          )
                        else
                          ListTile(
                            key: ValueKey(subItem.id),
                            dense: true,
                            minTileHeight: AppSizes.minTouchTarget,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: AppSizes.spaceXl,
                            ),
                            leading: Icon(
                              mapMenuSubIcon(subItem.icon),
                              size: 18,
                              color: posColors.cardContent,
                            ),
                            title: Text(
                              subItem.label,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                            onTap: () {
                              Navigator.of(context).pop();
                              onSubItemTap(menu, subItem, null);
                            },
                          ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
