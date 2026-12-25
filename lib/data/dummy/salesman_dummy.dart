import '../models/salesman.dart';

/// Initial dummy salesman records matching the legacy SmartServ lookup sample.
final List<Salesman> initialSalesmenDummy = [
  Salesman(
    id: '6',
    name: 'SIMRAN',
    password: 'simran_demo_pass',
    dateOfJoin: DateTime.utc(2013, 5, 26),
    address: '',
    phone: '',
    commissionPercent: 0,
    salaryPaise: 0,
    underId: '6',
  ),
  Salesman(
    id: '7',
    name: 'UMESH',
    password: 'umesh_demo_pass',
    dateOfJoin: DateTime.utc(2019, 8, 12),
    address: 'Sector 18, Main Market\nNear Metro Station\nNoida, UP',
    phone: '9876543210',
    commissionPercent: 2,
    salaryPaise: 1800000,
    underId: '6',
  ),
];
