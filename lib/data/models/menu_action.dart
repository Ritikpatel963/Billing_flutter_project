import 'package:equatable/equatable.dart';

/// Icon keys for toolbar actions, keeping data models free of UI framework types.
enum MenuActionIcon {
  shoppingCart,
  restaurant,
  inventory,
  description,
  delete,
  calendarMonth,
  accountBalanceWallet,
  construction,
  storage,
  barChart,
  menuBook,
  assignment,
  schedule,
  print,
  requestQuote,
  people,
}

/// Represents a single quick-action card in the POS home toolbar.
class MenuAction extends Equatable {
  const MenuAction({
    required this.id,
    required this.label,
    required this.icon,
    this.route,
  });

  final String id;
  final String label;
  final MenuActionIcon icon;
  final String? route;

  MenuAction copyWith({
    String? id,
    String? label,
    MenuActionIcon? icon,
    String? route,
  }) {
    return MenuAction(
      id: id ?? this.id,
      label: label ?? this.label,
      icon: icon ?? this.icon,
      route: route ?? this.route,
    );
  }

  @override
  List<Object?> get props => [id, label, icon, route];
}
