import '../dummy/home_menu_dummy.dart';
import '../models/menu_action.dart';
import '../models/top_menu_item.dart';

/// Contract for loading top menu items and quick-action toolbar entries.
abstract class HomeMenuRepository {
  Future<List<TopMenuItem>> fetchTopMenuItems();

  Future<List<MenuAction>> fetchMenuActions();
}

/// Dummy implementation backed by [HomeMenuDummy] with optional latency and failure flags.
class DummyHomeMenuRepository implements HomeMenuRepository {
  const DummyHomeMenuRepository({
    this.latency = const Duration(milliseconds: 120),
    this.shouldFail = false,
  });

  final Duration latency;
  final bool shouldFail;

  @override
  Future<List<TopMenuItem>> fetchTopMenuItems() async {
    if (latency > Duration.zero) {
      await Future<void>.delayed(latency);
    }
    if (shouldFail) {
      throw StateError('Failed to load navigation menu items.');
    }
    return HomeMenuDummy.topMenuItems;
  }

  @override
  Future<List<MenuAction>> fetchMenuActions() async {
    if (latency > Duration.zero) {
      await Future<void>.delayed(latency);
    }
    if (shouldFail) {
      throw StateError('Failed to load POS action toolbar items.');
    }
    return HomeMenuDummy.actions;
  }
}
