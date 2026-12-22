import 'package:equatable/equatable.dart';

class BeneficiaryEntity extends Equatable {
  const BeneficiaryEntity({
    required this.id,
    required this.nickname,
    required this.phone,
    required this.monthlySpent,
  });

  final String id;
  final String nickname;
  final String phone;
  final double monthlySpent;

  @override
  List<Object> get props => [id, nickname, phone, monthlySpent];
}
