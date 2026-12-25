import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';
import '../../../data/models/top_menu_item.dart';
import 'menu_dropdown_panel.dart';

/// Full-width top navigation bar with faded vertical dividers and anchored dropdown menus.
class TopMenuBar extends StatefulWidget {
  const TopMenuBar({
    super.key,
    required this.items,
    required this.selectedId,
    required this.openMenuId,
    required this.scrollable,
    required this.onToggleMenu,
    required this.onCloseMenu,
    required this.onSubItemTap,
  });

  final List<TopMenuItem> items;
  final String selectedId;
  final String? openMenuId;
  final bool scrollable;
  final ValueChanged<TopMenuItem> onToggleMenu;
  final VoidCallback onCloseMenu;
  final void Function(
    TopMenuItem menu,
    MenuSubItem subItem,
    MenuSubItem? parent,
  ) onSubItemTap;

  @override
  State<TopMenuBar> createState() => _TopMenuBarState();
}

class _TopMenuBarState extends State<TopMenuBar> {
  final OverlayPortalController _overlayController = OverlayPortalController();
  final Object _tapRegionGroup = Object();
  final Map<String, GlobalKey> _itemKeys = {};

  GlobalKey _keyFor(String id) =>
      _itemKeys.putIfAbsent(id, () => GlobalKey(debugLabel: 'menu_$id'));

  void _syncOverlay() {
    final shouldShow = widget.openMenuId != null &&
        widget.items.any(
          (item) => item.id == widget.openMenuId && item.sections.isNotEmpty,
        );
    if (shouldShow && !_overlayController.isShowing) {
      _overlayController.show();
    } else if (!shouldShow && _overlayController.isShowing) {
      _overlayController.hide();
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _syncOverlay();
    });
  }

  @override
  void didUpdateWidget(covariant TopMenuBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.openMenuId != widget.openMenuId ||
        oldWidget.items != widget.items) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _syncOverlay();
      });
    }
  }

  Widget _buildOverlay(BuildContext overlayContext) {
    final openId = widget.openMenuId;
    if (openId == null) return const SizedBox.shrink();

    final menu = widget.items.firstWhere(
      (item) => item.id == openId,
      orElse: () => widget.items.first,
    );
    if (menu.sections.isEmpty) return const SizedBox.shrink();

    final mediaSize = MediaQuery.sizeOf(context);
    const edgeMargin = 12.0;
    final availableWidth = (mediaSize.width - edgeMargin * 2).clamp(240.0, 1200.0);
    final panelWidth = MenuDropdownPanel.preferredWidthFor(menu, availableWidth);

    var anchorLeft = edgeMargin;
    var anchorTop = AppSizes.topMenuHeight + 4;

    final itemContext = _itemKeys[menu.id]?.currentContext;
    if (itemContext != null) {
      final box = itemContext.findRenderObject() as RenderBox?;
      if (box != null && box.hasSize) {
        final origin = box.localToGlobal(Offset.zero);
        anchorLeft = origin.dx;
        anchorTop = origin.dy + box.size.height + 4;
      }
    }

    final maxLeft = (mediaSize.width - panelWidth - edgeMargin)
        .clamp(edgeMargin, double.infinity);
    final clampedLeft = anchorLeft.clamp(edgeMargin, maxLeft);
    final maxHeight = (mediaSize.height - anchorTop - edgeMargin)
        .clamp(180.0, 620.0);

    return Stack(
      children: [
        Positioned(
          left: clampedLeft,
          top: anchorTop,
          child: TapRegion(
            groupId: _tapRegionGroup,
            onTapOutside: (_) => widget.onCloseMenu(),
            child: CallbackShortcuts(
              bindings: {
                const SingleActivator(LogicalKeyboardKey.escape):
                    widget.onCloseMenu,
              },
              child: MenuDropdownPanel(
                menu: menu,
                maxWidth: availableWidth,
                maxHeight: maxHeight,
                onItemTap: (subItem, parent) =>
                    widget.onSubItemTap(menu, subItem, parent),
                onClose: widget.onCloseMenu,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;

    final row = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < widget.items.length; i++) ...[
          _TopMenuBarItem(
            key: _keyFor(widget.items[i].id),
            item: widget.items[i],
            selected: widget.items[i].id == widget.selectedId,
            isOpen: widget.items[i].id == widget.openMenuId,
            onTap: () => widget.onToggleMenu(widget.items[i]),
          ),
          if (i < widget.items.length - 1)
            Container(
              width: AppSizes.topMenuDividerWidth,
              height: AppSizes.topMenuDividerHeight,
              color: posColors.headerDivider,
            ),
        ],
      ],
    );

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): widget.onCloseMenu,
      },
      child: Focus(
        child: TapRegion(
          groupId: _tapRegionGroup,
          child: OverlayPortal(
            controller: _overlayController,
            overlayChildBuilder: _buildOverlay,
            child: Material(
              color: posColors.headerBackground,
              child: SizedBox(
                height: AppSizes.topMenuHeight,
                width: double.infinity,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.spaceSm,
                    ),
                    child: row,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TopMenuBarItem extends StatelessWidget {
  const _TopMenuBarItem({
    super.key,
    required this.item,
    required this.selected,
    required this.isOpen,
    required this.onTap,
  });

  final TopMenuItem item;
  final bool selected;
  final bool isOpen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final posColors = context.posColors;
    final labelStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
          color: posColors.onHeader,
        );
    final hasDropdown = item.sections.isNotEmpty;

    return Semantics(
      button: true,
      selected: selected,
      expanded: isOpen,
      label: item.label,
      child: InkWell(
        onTap: onTap,
        hoverColor: posColors.headerHoverBackground,
        splashColor: posColors.headerSelectedBackground,
        highlightColor: posColors.headerSelectedBackground,
        child: Container(
          height: AppSizes.topMenuHeight,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.topMenuItemPaddingH,
          ),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: (isOpen || selected)
                ? posColors.headerSelectedBackground
                : null,
            border: isOpen
                ? Border(
                    bottom: BorderSide(
                      color: posColors.brandIcon,
                      width: 3,
                    ),
                  )
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                item.label,
                maxLines: 1,
                softWrap: false,
                style: labelStyle,
              ),
              if (hasDropdown) ...[
                const SizedBox(width: AppSizes.spaceXs),
                AnimatedRotation(
                  turns: isOpen ? 0.5 : 0,
                  duration: AppSizes.quickTransition,
                  child: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 16,
                    color: posColors.onHeader.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
