import 'package:equatable/equatable.dart';

import 'beneficiary_entity.dart';
import 'transaction_entity.dart';
import 'user_entity.dart';

class DashboardEntity extends Equatable {
  const DashboardEntity({
    required this.user,
    required this.beneficiaries,
    required this.transactions,
    required this.monthlyTotalSpent,
    required this.isOffline,
  });

  final UserEntity user;
  final List<BeneficiaryEntity> beneficiaries;
  final List<TransactionEntity> transactions;
  final double monthlyTotalSpent;
  final bool isOffline;

  @override
  List<Object> get props => [
    user,
    beneficiaries,
    transactions,
    monthlyTotalSpent,
    isOffline,
  ];
}
