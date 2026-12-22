import 'package:equatable/equatable.dart';

class TopUpParams extends Equatable {
  const TopUpParams({required this.beneficiaryId, required this.amount});

  final String beneficiaryId;
  final double amount;

  @override
  List<Object> get props => [beneficiaryId, amount];
}
