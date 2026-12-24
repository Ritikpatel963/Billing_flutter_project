import 'package:equatable/equatable.dart';

/// Immutable floor lookup option referenced by [PosTable].
class FloorOption extends Equatable {
  const FloorOption({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;

  @override
  List<Object?> get props => [id, name];
}

/// Immutable waiter lookup option referenced by [PosTable].
class WaiterOption extends Equatable {
  const WaiterOption({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;

  @override
  List<Object?> get props => [id, name];
}

/// Immutable Table Master record (named [PosTable] to avoid clashing with Flutter's `Table`).
class PosTable extends Equatable {
  const PosTable({
    required this.id,
    required this.floorId,
    required this.waiterId,
    required this.location,
    required this.displayOnScreen,
    required this.isHomeDelivery,
  });

  final String id;
  final String floorId;
  final String waiterId;
  final String location;
  final bool displayOnScreen;
  final bool isHomeDelivery;

  PosTable copyWith({
    String? id,
    String? floorId,
    String? waiterId,
    String? location,
    bool? displayOnScreen,
    bool? isHomeDelivery,
  }) {
    return PosTable(
      id: id ?? this.id,
      floorId: floorId ?? this.floorId,
      waiterId: waiterId ?? this.waiterId,
      location: location ?? this.location,
      displayOnScreen: displayOnScreen ?? this.displayOnScreen,
      isHomeDelivery: isHomeDelivery ?? this.isHomeDelivery,
    );
  }

  @override
  List<Object?> get props => [
        id,
        floorId,
        waiterId,
        location,
        displayOnScreen,
        isHomeDelivery,
      ];
}
