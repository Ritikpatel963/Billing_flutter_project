import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/pos_table.dart';
import '../../../data/repositories/table_repository.dart';

enum TableFormMode { view, add, edit }

enum TableLookupMode { tables, floors, waiters }

final tableRepositoryProvider = Provider<TableRepository>(
  (ref) => DummyTableRepository(),
);

class TableListNotifier extends AsyncNotifier<List<PosTable>> {
  @override
  Future<List<PosTable>> build() =>
      ref.watch(tableRepositoryProvider).fetchAll();

  Future<PosTable> saveRecord(PosTable table, {required bool isNew}) async {
    final saved =
        await ref.read(tableRepositoryProvider).save(table, isNew: isNew);
    final updated = await ref.read(tableRepositoryProvider).fetchAll();
    state = AsyncData(updated);
    return saved;
  }

  Future<void> deleteRecord(String id) async {
    await ref.read(tableRepositoryProvider).delete(id);
    final updated = await ref.read(tableRepositoryProvider).fetchAll();
    state = AsyncData(updated);
  }
}

final tableListProvider =
    AsyncNotifierProvider<TableListNotifier, List<PosTable>>(
  TableListNotifier.new,
);

final floorOptionsProvider = FutureProvider<List<FloorOption>>(
  (ref) => ref.watch(tableRepositoryProvider).fetchFloors(),
);

final waiterOptionsProvider = FutureProvider<List<WaiterOption>>(
  (ref) => ref.watch(tableRepositoryProvider).fetchWaiters(),
);

class TableModeNotifier extends Notifier<TableFormMode> {
  @override
  TableFormMode build() => TableFormMode.view;

  void setMode(TableFormMode mode) => state = mode;
}

final tableModeProvider = NotifierProvider<TableModeNotifier, TableFormMode>(
  TableModeNotifier.new,
);

class SelectedTableIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? id) => state = id;
}

final selectedTableIdProvider =
    NotifierProvider<SelectedTableIdNotifier, String?>(
  SelectedTableIdNotifier.new,
);

class TableLookupStateNotifier extends Notifier<TableLookupMode?> {
  @override
  TableLookupMode? build() => null;

  void open(TableLookupMode mode) => state = mode;

  void toggleTables() {
    state = state == TableLookupMode.tables ? null : TableLookupMode.tables;
  }

  void close() => state = null;
}

final tableLookupModeProvider =
    NotifierProvider<TableLookupStateNotifier, TableLookupMode?>(
  TableLookupStateNotifier.new,
);

final selectedTableProvider = Provider<PosTable?>((ref) {
  final list = ref.watch(tableListProvider).value;
  if (list == null || list.isEmpty) return null;
  final selectedId = ref.watch(selectedTableIdProvider);
  if (selectedId == null) return list.first;
  return list.firstWhere(
    (t) => t.id == selectedId,
    orElse: () => list.first,
  );
});

String resolveFloorName(List<FloorOption> floors, String floorId) {
  final trimmed = floorId.trim();
  for (final floor in floors) {
    if (floor.id == trimmed) return floor.name;
  }
  return '';
}

String resolveWaiterName(List<WaiterOption> waiters, String waiterId) {
  final trimmed = waiterId.trim();
  for (final waiter in waiters) {
    if (waiter.id == trimmed) return waiter.name;
  }
  return '';
}
