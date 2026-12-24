import '../models/pos_table.dart';

/// Dummy floor options for Table Master lookup.
const List<FloorOption> floorsDummy = [
  FloorOption(id: '1', name: 'REST'),
  FloorOption(id: '2', name: 'AC HALL'),
  FloorOption(id: '3', name: 'ROOFTOP'),
  FloorOption(id: '4', name: 'GARDEN'),
  FloorOption(id: '5', name: 'DELIVERY'),
];

/// Dummy waiter options for Table Master lookup.
const List<WaiterOption> waitersDummy = [
  WaiterOption(id: '1', name: 'RAJU'),
  WaiterOption(id: '6', name: 'SIMRAN'),
  WaiterOption(id: '7', name: 'UMESH'),
  WaiterOption(id: '8', name: 'ANIL'),
];

/// Initial dummy table records (`1`..`15`) matching the SmartServ screenshot sample.
final List<PosTable> initialTablesDummy = [
  for (var i = 1; i <= 15; i++)
    PosTable(
      id: '$i',
      floorId: i <= 6
          ? '1'
          : i <= 10
              ? '2'
              : i <= 13
                  ? '3'
                  : i == 14
                      ? '4'
                      : '5',
      waiterId: i <= 5
          ? '1'
          : i <= 10
              ? '6'
              : '7',
      location: i <= 10 ? '1' : '2',
      displayOnScreen: true,
      isHomeDelivery: i == 15,
    ),
];
