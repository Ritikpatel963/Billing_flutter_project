import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/salesman.dart';
import '../../../data/repositories/salesman_repository.dart';

enum SalesmanFormMode { view, add, edit }

final salesmanRepositoryProvider = Provider<SalesmanRepository>(
  (ref) => DummySalesmanRepository(),
);

class SalesmanListNotifier extends AsyncNotifier<List<Salesman>> {
  @override
  Future<List<Salesman>> build() =>
      ref.watch(salesmanRepositoryProvider).fetchAll();

  Future<Salesman> saveRecord(Salesman salesman, {required bool isNew}) async {
    final saved = await ref
        .read(salesmanRepositoryProvider)
        .save(salesman, isNew: isNew);
    final updated = await ref.read(salesmanRepositoryProvider).fetchAll();
    state = AsyncData(updated);
    return saved;
  }

  Future<void> deleteRecord(String id) async {
    await ref.read(salesmanRepositoryProvider).delete(id);
    final updated = await ref.read(salesmanRepositoryProvider).fetchAll();
    state = AsyncData(updated);
  }
}

final salesmanListProvider =
    AsyncNotifierProvider<SalesmanListNotifier, List<Salesman>>(
  SalesmanListNotifier.new,
);

class SalesmanModeNotifier extends Notifier<SalesmanFormMode> {
  @override
  SalesmanFormMode build() => SalesmanFormMode.view;

  void setMode(SalesmanFormMode mode) => state = mode;
}

final salesmanModeProvider =
    NotifierProvider<SalesmanModeNotifier, SalesmanFormMode>(
  SalesmanModeNotifier.new,
);

class SelectedSalesmanIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? id) => state = id;
}

final selectedSalesmanIdProvider =
    NotifierProvider<SelectedSalesmanIdNotifier, String?>(
  SelectedSalesmanIdNotifier.new,
);

class SalesmanLookupOpenNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setOpen(bool value) => state = value;

  void toggle() => state = !state;
}

final salesmanLookupOpenProvider =
    NotifierProvider<SalesmanLookupOpenNotifier, bool>(
  SalesmanLookupOpenNotifier.new,
);

/// Currently selected salesman, falling back to the first record when available.
final selectedSalesmanProvider = Provider<Salesman?>((ref) {
  final list = ref.watch(salesmanListProvider).value;
  if (list == null || list.isEmpty) return null;
  final selectedId = ref.watch(selectedSalesmanIdProvider);
  if (selectedId == null) return list.first;
  return list.firstWhere(
    (s) => s.id == selectedId,
    orElse: () => list.first,
  );
});

/// Helper to resolve a salesman's display name for the `Under` field.
String resolveUnderName(List<Salesman> records, String underId) {
  final trimmed = underId.trim();
  if (trimmed.isEmpty) return '';
  for (final record in records) {
    if (record.id == trimmed) return record.name;
  }
  return '';
}
