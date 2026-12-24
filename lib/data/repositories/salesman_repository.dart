import '../dummy/salesman_dummy.dart';
import '../models/salesman.dart';

/// Abstract contract for Salesman Master CRUD operations.
abstract class SalesmanRepository {
  Future<List<Salesman>> fetchAll();

  Future<Salesman> save(Salesman salesman, {required bool isNew});

  Future<void> delete(String id);
}

/// Dummy in-memory repository with configurable latency and error simulation.
class DummySalesmanRepository implements SalesmanRepository {
  DummySalesmanRepository({
    this.latency = const Duration(milliseconds: 150),
    this.shouldFail = false,
    List<Salesman>? seed,
  }) : _records = List<Salesman>.from(seed ?? initialSalesmenDummy);

  final Duration latency;
  final bool shouldFail;
  final List<Salesman> _records;

  Future<void> _delayAndCheckError(String action) async {
    if (latency > Duration.zero) {
      await Future<void>.delayed(latency);
    }
    if (shouldFail) {
      throw StateError('Failed to $action salesman records.');
    }
  }

  @override
  Future<List<Salesman>> fetchAll() async {
    await _delayAndCheckError('load');
    return List<Salesman>.unmodifiable(_records);
  }

  @override
  Future<Salesman> save(Salesman salesman, {required bool isNew}) async {
    await _delayAndCheckError('save');
    if (isNew) {
      final assignedId = salesman.id.trim().isEmpty
          ? _nextNumericId()
          : salesman.id.trim();
      final created = salesman.copyWith(id: assignedId);
      _records.add(created);
      return created;
    }

    final index = _records.indexWhere((s) => s.id == salesman.id);
    if (index == -1) {
      _records.add(salesman);
    } else {
      _records[index] = salesman;
    }
    return salesman;
  }

  @override
  Future<void> delete(String id) async {
    await _delayAndCheckError('delete');
    _records.removeWhere((s) => s.id == id);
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
