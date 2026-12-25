import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/menu_action.dart';
import '../../data/models/top_menu_item.dart';
import '../../data/repositories/home_menu_repository.dart';

/// Shared repository provider for the persistent navigation shell.
final homeMenuRepositoryProvider = Provider<HomeMenuRepository>(
  (ref) => const DummyHomeMenuRepository(),
);

final topMenuItemsProvider = FutureProvider<List<TopMenuItem>>(
  (ref) => ref.watch(homeMenuRepositoryProvider).fetchTopMenuItems(),
);

final menuActionsProvider = FutureProvider<List<MenuAction>>(
  (ref) => ref.watch(homeMenuRepositoryProvider).fetchMenuActions(),
);

class SelectedMenuIdNotifier extends Notifier<String> {
  @override
  String build() => 'pos';

  void select(String id) {
    state = id;
  }
}

final selectedMenuIdProvider =
    NotifierProvider<SelectedMenuIdNotifier, String>(
  SelectedMenuIdNotifier.new,
);

class OpenMenuIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void toggle(String id) {
    state = state == id ? null : id;
  }

  void close() {
    state = null;
  }
}

final openMenuIdProvider = NotifierProvider<OpenMenuIdNotifier, String?>(
  OpenMenuIdNotifier.new,
);

class SelectedActionIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String id) {
    state = id;
  }
}

final selectedActionIdProvider =
    NotifierProvider<SelectedActionIdNotifier, String?>(
  SelectedActionIdNotifier.new,
);
