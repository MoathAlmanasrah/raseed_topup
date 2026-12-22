import 'package:equatable/equatable.dart';

class TransactionEntity extends Equatable {
  const TransactionEntity({
    required this.id,
    required this.beneficiaryId,
    required this.beneficiaryName,
    required this.amount,
    required this.fee,
    required this.createdAt,
  });

  final String id;
  final String beneficiaryId;
  final String beneficiaryName;
  final double amount;
  final double fee;
  final DateTime createdAt;

  double get total => amount + fee;

  @override
  List<Object> get props => [
    id,
    beneficiaryId,
    beneficiaryName,
    amount,
    fee,
    createdAt,
  ];
}
