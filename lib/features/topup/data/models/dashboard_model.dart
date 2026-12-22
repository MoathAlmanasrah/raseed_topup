import '../../domain/entities/dashboard_entity.dart';
import 'beneficiary_model.dart';
import 'transaction_model.dart';
import 'user_model.dart';

class DashboardModel extends DashboardEntity {
  const DashboardModel({
    required super.user,
    required super.beneficiaries,
    required super.transactions,
    required super.monthlyTotalSpent,
    required super.isOffline,
  });

  factory DashboardModel.fromJson(
    Map<String, dynamic> json, {
    bool isOffline = false,
  }) {
    return DashboardModel(
      user: UserModel.fromJson(Map<String, dynamic>.from(json['user'] as Map)),
      beneficiaries: (json['beneficiaries'] as List)
          .map(
            (item) => BeneficiaryModel.fromJson(
              Map<String, dynamic>.from(item as Map),
            ),
          )
          .toList(),
      transactions: (json['transactions'] as List)
          .map(
            (item) => TransactionModel.fromJson(
              Map<String, dynamic>.from(item as Map),
            ),
          )
          .toList(),
      monthlyTotalSpent: (json['monthlyTotalSpent'] as num).toDouble(),
      isOffline: isOffline,
    );
  }

  Map<String, dynamic> toJson() => {
    'user': UserModel(
      id: user.id,
      name: user.name,
      balance: user.balance,
      isVerified: user.isVerified,
    ).toJson(),
    'beneficiaries': beneficiaries
        .map(
          (item) => BeneficiaryModel(
            id: item.id,
            nickname: item.nickname,
            phone: item.phone,
            monthlySpent: item.monthlySpent,
          ).toJson(),
        )
        .toList(),
    'transactions': transactions
        .map(
          (item) => TransactionModel(
            id: item.id,
            beneficiaryId: item.beneficiaryId,
            beneficiaryName: item.beneficiaryName,
            amount: item.amount,
            fee: item.fee,
            createdAt: item.createdAt,
          ).toJson(),
        )
        .toList(),
    'monthlyTotalSpent': monthlyTotalSpent,
  };
}
