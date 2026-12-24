import 'package:equatable/equatable.dart';

/// Immutable salesman master record. Money is stored strictly in integer paise.
class Salesman extends Equatable {
  const Salesman({
    required this.id,
    required this.name,
    required this.password,
    required this.dateOfJoin,
    required this.address,
    required this.phone,
    required this.commissionPercent,
    required this.salaryPaise,
    this.underId,
  });

  final String id;
  final String name;
  final String password;
  final DateTime dateOfJoin;
  final String address;
  final String phone;
  final int commissionPercent;
  final int salaryPaise;
  final String? underId;

  Salesman copyWith({
    String? id,
    String? name,
    String? password,
    DateTime? dateOfJoin,
    String? address,
    String? phone,
    int? commissionPercent,
    int? salaryPaise,
    String? underId,
    bool clearUnderId = false,
  }) {
    return Salesman(
      id: id ?? this.id,
      name: name ?? this.name,
      password: password ?? this.password,
      dateOfJoin: dateOfJoin ?? this.dateOfJoin,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      commissionPercent: commissionPercent ?? this.commissionPercent,
      salaryPaise: salaryPaise ?? this.salaryPaise,
      underId: clearUnderId ? null : (underId ?? this.underId),
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        password,
        dateOfJoin,
        address,
        phone,
        commissionPercent,
        salaryPaise,
        underId,
      ];
}
