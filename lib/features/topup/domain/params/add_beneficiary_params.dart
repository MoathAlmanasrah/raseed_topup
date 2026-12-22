import 'package:equatable/equatable.dart';

class AddBeneficiaryParams extends Equatable {
  const AddBeneficiaryParams({required this.nickname, required this.phone});

  final String nickname;
  final String phone;

  @override
  List<Object> get props => [nickname, phone];
}
