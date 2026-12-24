import '../dummy/table_dummy.dart';
import '../models/pos_table.dart';

/// Abstract contract for Table Master CRUD and reference lookups.
abstract class TableRepository {
  Future<List<PosTable>> fetchAll();

  Future<List<FloorOption>> fetchFloors();

  Future<List<WaiterOption>> fetchWaiters();

  Future<PosTable> save(PosTable table, {required bool isNew});

  Future<void> delete(String id);
}

/// Dummy in-memory repository with configurable latency and error simulation.
class DummyTableRepository implements TableRepository {
  DummyTableRepository({
    this.latency = const Duration(milliseconds: 150),
    this.shouldFail = false,
    List<PosTable>? seed,
  }) : _records = List<PosTable>.from(seed ?? initialTablesDummy);

  final Duration latency;
  final bool shouldFail;
  final List<PosTable> _records;

  Future<void> _delayAndCheckError(String action) async {
    if (latency > Duration.zero) {
      await Future<void>.delayed(latency);
    }
    if (shouldFail) {
      throw StateError('Failed to $action table records.');
    }
  }

  @override
  Future<List<PosTable>> fetchAll() async {
    await _delayAndCheckError('load');
    return List<PosTable>.unmodifiable(_records);
  }

  @override
  Future<List<FloorOption>> fetchFloors() async {
    await _delayAndCheckError('load floors for');
    return floorsDummy;
  }

  @override
  Future<List<WaiterOption>> fetchWaiters() async {
    await _delayAndCheckError('load waiters for');
    return waitersDummy;
  }

  @override
  Future<PosTable> save(PosTable table, {required bool isNew}) async {
    await _delayAndCheckError('save');
    if (isNew) {
      final assignedId =
          table.id.trim().isEmpty ? _nextNumericId() : table.id.trim();
      final created = table.copyWith(id: assignedId);
      _records.add(created);
      return created;
    }

    final index = _records.indexWhere((t) => t.id == table.id);
    if (index == -1) {
      _records.add(table);
    } else {
      _records[index] = table;
    }
    return table;
  }

  @override
  Future<void> delete(String id) async {
    await _delayAndCheckError('delete');
    _records.removeWhere((t) => t.id == id);
  }

  String _nextNumericId() {
    var maxId = 0;
    for (final record in _records) {
      final parsed = int.tryParse(record.id);
      if (parsed != null && parsed > maxId) {
        maxId = parsed;
      }
    }
    return '${maxId + 1}';
  }
}
