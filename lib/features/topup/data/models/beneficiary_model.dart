import '../../domain/entities/beneficiary_entity.dart';

class BeneficiaryModel extends BeneficiaryEntity {
  const BeneficiaryModel({
    required super.id,
    required super.nickname,
    required super.phone,
    required super.monthlySpent,
  });

  factory BeneficiaryModel.fromJson(Map<String, dynamic> json) {
    return BeneficiaryModel(
      id: json['id'] as String,
      nickname: json['nickname'] as String,
      phone: json['phone'] as String,
      monthlySpent: (json['monthlySpent'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nickname': nickname,
    'phone': phone,
    'monthlySpent': monthlySpent,
  };
}
