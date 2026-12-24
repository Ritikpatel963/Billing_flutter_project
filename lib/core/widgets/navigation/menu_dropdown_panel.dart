import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';
import '../../../data/models/top_menu_item.dart';
import 'menu_action_icon_mapper.dart';

/// Modern themed dropdown / mega-menu panel with in-panel drill-down for nested submenus.
class MenuDropdownPanel extends StatefulWidget {
  const MenuDropdownPanel({
    super.key,
    required this.menu,
    required this.maxWidth,
    required this.maxHeight,
    required this.onItemTap,
    required this.onClose,
  });

  final TopMenuItem menu;
  final double maxWidth;
  final double maxHeight;
  final void Function(MenuSubItem item, MenuSubItem? parent) onItemTap;
  final VoidCallback onClose;

  static const double _singleColumnWidth = 308;
  static const double _multiColumnWidth = 270;
  static const double _submenuTwoColumnWidth = 564;
  static const double _columnDividerWidth = 1;
  static const double _panelPadding = 12;

  /// Computes the preferred panel width for a given menu and viewport budget.
  static double preferredWidthFor(TopMenuItem menu, double availableWidth) {
    final useMultiColumn = menu.sections.length >= 3 && availableWidth >= 780;

    final rawWidth = useMultiColumn
        ? menu.sections.length * _multiColumnWidth +
            (menu.sections.length - 1) *
                (_columnDividerWidth + _panelPadding * 2) +
            _panelPadding * 2
        : _singleColumnWidth;

    return rawWidth.clamp(240.0, availableWidth);
  }

  @override
  State<MenuDropdownPanel> createState() => _MenuDropdownPanelState();
}

class _MenuDropdownPanelState extends State<MenuDropdownPanel> {
  MenuSubItem? _activeSubmenu;

  @override
  void didUpdateWidget(covariant MenuDropdownPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.menu.id != widget.menu.id) {
      _activeSubmenu = null;
    }
  }

  double _panelWidthForCurrentView() {
    final submenu = _activeSubmenu;
    if (submenu != null) {
      final useTwoColumns =
          submenu.children.length > 8 && widget.maxWidth >= 580;
      final desired = useTwoColumns
          ? MenuDropdownPanel._submenuTwoColumnWidth
          : 330.0;
      return desired.clamp(240.0, widget.maxWidth);
    }
    return MenuDropdownPanel.preferredWidthFor(widget.menu, widget.maxWidth);
  }

  void _handleItemTap(MenuSubItem item) {
    if (item.hasSubmenu) {
      setState(() => _activeSubmenu = item);
      return;
    }
    widget.onItemTap(item, _activeSubmenu);
  }

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final submenu = _activeSubmenu;
    final panelWidth = _panelWidthForCurrentView();
    final itemCount =
        submenu != null ? submenu.children.length : widget.menu.totalItemCount;

    return Material(
      color: Colors.transparent,
      child: AnimatedContainer(
        duration: AppSizes.quickTransition,
        curve: Curves.easeOut,
        width: panelWidth,
        constraints: BoxConstraints(maxHeight: widget.maxHeight),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: posColors.cardBorder),
          boxShadow: [
            BoxShadow(
              color: posColors.cardShadow.withValues(alpha: 0.35),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: posColors.cardShadow.withValues(alpha: 0.16),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _DropdownHeader(
              title: submenu?.label ?? widget.menu.label,
              parentTitle: submenu != null ? widget.menu.label : null,
              itemCount: itemCount,
              onBack: submenu != null
                  ? () => setState(() => _activeSubmenu = null)
                  : null,
              onClose: widget.onClose,
              posColors: posColors,
              textTheme: textTheme,
            ),
            Flexible(
              child: AnimatedSwitcher(
                duration: AppSizes.quickTransition,
                child: submenu != null
                    ? _SubmenuView(
                        key: ValueKey('sub_${submenu.id}'),
                        parent: submenu,
                        maxWidth: widget.maxWidth,
                        onItemTap: (child) => widget.onItemTap(child, submenu),
                      )
                    : _RootSectionsView(
                        key: ValueKey('root_${widget.menu.id}'),
                        menu: widget.menu,
                        maxWidth: widget.maxWidth,
                        onItemTap: _handleItemTap,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RootSectionsView extends StatelessWidget {
  const _RootSectionsView({
    super.key,
    required this.menu,
    required this.maxWidth,
    required this.onItemTap,
  });

  final TopMenuItem menu;
  final double maxWidth;
  final ValueChanged<MenuSubItem> onItemTap;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final useMultiColumn = menu.sections.length >= 3 && maxWidth >= 780;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(MenuDropdownPanel._panelPadding),
      child: useMultiColumn
          ? IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < menu.sections.length; i++) ...[
                    Expanded(
                      child: _MenuSectionBlock(
                        section: menu.sections[i],
                        onItemTap: onItemTap,
                      ),
                    ),
                    if (i < menu.sections.length - 1)
                      Container(
                        width: MenuDropdownPanel._columnDividerWidth,
                        margin: const EdgeInsets.symmetric(
                          horizontal: MenuDropdownPanel._panelPadding,
                          vertical: AppSizes.spaceXs,
                        ),
                        color: posColors.cardBorder.withValues(alpha: 0.7),
                      ),
                  ],
                ],
              ),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < menu.sections.length; i++) ...[
                  _MenuSectionBlock(
                    section: menu.sections[i],
                    onItemTap: onItemTap,
                  ),
                  if (i < menu.sections.length - 1)
                    Divider(
                      height: AppSizes.spaceXl,
                      color: posColors.cardBorder.withValues(alpha: 0.7),
                    ),
                ],
              ],
            ),
    );
  }
}

class _SubmenuView extends StatelessWidget {
  const _SubmenuView({
    super.key,
    required this.parent,
    required this.maxWidth,
    required this.onItemTap,
  });

  final MenuSubItem parent;
  final double maxWidth;
  final ValueChanged<MenuSubItem> onItemTap;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final items = parent.children;
    final useTwoColumns = items.length > 8 && maxWidth >= 580;

    if (!useTwoColumns) {
      return SingleChildScrollView(
        padding: const EdgeInsets.all(MenuDropdownPanel._panelPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final item in items)
              _DropdownItemRow(
                key: ValueKey(item.id),
                item: item,
                onTap: () => onItemTap(item),
              ),
          ],
        ),
      );
    }

    final splitIndex = (items.length / 2).ceil();
    final leftItems = items.sublist(0, splitIndex);
    final rightItems = items.sublist(splitIndex);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(MenuDropdownPanel._panelPadding),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final item in leftItems)
                    _DropdownItemRow(
                      key: ValueKey(item.id),
                      item: item,
                      onTap: () => onItemTap(item),
                    ),
                ],
              ),
            ),
            Container(
              width: MenuDropdownPanel._columnDividerWidth,
              margin: const EdgeInsets.symmetric(
                horizontal: MenuDropdownPanel._panelPadding,
                vertical: AppSizes.spaceXs,
              ),
              color: posColors.cardBorder.withValues(alpha: 0.7),
            ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final item in rightItems)
                    _DropdownItemRow(
                      key: ValueKey(item.id),
                      item: item,
                      onTap: () => onItemTap(item),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DropdownHeader extends StatelessWidget {
  const _DropdownHeader({
    required this.title,
    required this.parentTitle,
    required this.itemCount,
    required this.onBack,
    required this.onClose,
    required this.posColors,
    required this.textTheme,
  });

  final String title;
  final String? parentTitle;
  final int itemCount;
  final VoidCallback? onBack;
  final VoidCallback onClose;
  final PosColors posColors;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.spaceLg,
        vertical: AppSizes.spaceMd,
      ),
      decoration: BoxDecoration(
        color: posColors.cardBackground,
        border: Border(
          bottom: BorderSide(color: posColors.cardBorder),
        ),
      ),
      child: Row(
        children: [
          if (onBack != null) ...[
            InkWell(
              onTap: onBack,
              borderRadius: BorderRadius.circular(6),
              hoverColor: posColors.cardHoverBackground,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.spaceXs,
                  vertical: 2,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.arrow_back_rounded,
                      size: 16,
                      color: posColors.accent,
                    ),
                    if (parentTitle != null) ...[
                      const SizedBox(width: AppSizes.spaceXs),
                      Text(
                        parentTitle!,
                        style: textTheme.bodySmall?.copyWith(
                          color: posColors.accent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.spaceXs),
              child: Text(
                '/',
                style: textTheme.bodySmall?.copyWith(
                  color: posColors.cardContent.withValues(alpha: 0.5),
                ),
              ),
            ),
          ] else ...[
            Container(
              width: 4,
              height: 16,
              decoration: BoxDecoration(
                color: posColors.accent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: AppSizes.spaceMd),
          ],
          Flexible(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleSmall?.copyWith(
                color: posColors.cardContent,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: AppSizes.spaceMd),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.spaceMd,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: posColors.accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '$itemCount items',
              style: textTheme.bodySmall?.copyWith(
                color: posColors.cardContent,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: onClose,
            icon: const Icon(Icons.close_rounded, size: 18),
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
            color: posColors.cardContent,
          ),
        ],
      ),
    );
  }
}

class _MenuSectionBlock extends StatelessWidget {
  const _MenuSectionBlock({
    required this.section,
    required this.onItemTap,
  });

  final MenuSection section;
  final ValueChanged<MenuSubItem> onItemTap;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.spaceMd,
            AppSizes.spaceXs,
            AppSizes.spaceMd,
            AppSizes.spaceSm,
          ),
          child: Text(
            section.title.toUpperCase(),
            style: textTheme.bodySmall?.copyWith(
              color: posColors.accent,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
          ),
        ),
        for (final item in section.items)
          _DropdownItemRow(
            key: ValueKey(item.id),
            item: item,
            onTap: () => onItemTap(item),
          ),
      ],
    );
  }
}

class _DropdownItemRow extends StatefulWidget {
  const _DropdownItemRow({
    super.key,
    required this.item,
    required this.onTap,
  });

  final MenuSubItem item;
  final VoidCallback onTap;

  @override
  State<_DropdownItemRow> createState() => _DropdownItemRowState();
}

class _DropdownItemRowState extends State<_DropdownItemRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onTap,
        onHover: (hovered) {
          if (_hovered != hovered) {
            setState(() => _hovered = hovered);
          }
        },
        borderRadius: BorderRadius.circular(8),
        hoverColor: posColors.cardHoverBackground,
        splashColor: posColors.accent.withValues(alpha: 0.14),
        highlightColor: posColors.accent.withValues(alpha: 0.08),
        child: Container(
          constraints: const BoxConstraints(minHeight: 36),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.spaceMd,
            vertical: AppSizes.spaceSm,
          ),
          child: Row(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: _hovered
                      ? posColors.accent.withValues(alpha: 0.16)
                      : posColors.cardBackground,
                  borderRadius: BorderRadius.circular(6),
                ),
                alignment: Alignment.center,
                child: Icon(
                  mapMenuSubIcon(widget.item.icon),
                  size: 16,
                  color: _hovered ? posColors.accent : posColors.cardContent,
                ),
              ),
              const SizedBox(width: AppSizes.spaceMd),
              Expanded(
                child: Text(
                  widget.item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    color: _hovered
                        ? posColors.cardContent
                        : colorScheme.onSurface,
                    fontWeight: _hovered ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
              if (widget.item.hasSubmenu) ...[
                const SizedBox(width: AppSizes.spaceXs),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: posColors.accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${widget.item.children.length}',
                    style: textTheme.bodySmall?.copyWith(
                      color: posColors.accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 2),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: _hovered
                      ? posColors.accent
                      : colorScheme.onSurfaceVariant,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
