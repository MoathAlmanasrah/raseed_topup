import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/config/app_constants.dart';
import '../models/beneficiary_model.dart';
import '../models/dashboard_model.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';

class MockTopUpStore {
  MockTopUpStore(this._prefs);

  final SharedPreferences _prefs;

  Future<DashboardModel> read() async {
    final raw = _prefs.getString(AppConstants.mockDbKey);
    if (raw == null) {
      final seeded = _seed();
      await save(seeded);
      return seeded;
    }
    return DashboardModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> save(DashboardModel data) {
    return _prefs.setString(
      AppConstants.mockDbKey,
      jsonEncode(_toStorage(data)),
    );
  }

  DashboardModel _seed() {
    const user = UserModel(
      id: 'user-1',
      name: 'Layan Al Mansoori',
      balance: 1280,
      isVerified: true,
    );
    const beneficiaries = [
      BeneficiaryModel(
        id: 'b1',
        nickname: 'My Etisalat',
        phone: '+971501234567',
        monthlySpent: 0,
      ),
      BeneficiaryModel(
        id: 'b2',
        nickname: 'Office Du',
        phone: '+971559876543',
        monthlySpent: 0,
      ),
    ];
    return _rebuild(
      user: user,
      beneficiaries: beneficiaries,
      transactions: const [],
    );
  }

  DashboardModel rebuild({
    required UserModel user,
    required List<BeneficiaryModel> beneficiaries,
    required List<TransactionModel> transactions,
  }) {
    return _rebuild(
      user: user,
      beneficiaries: beneficiaries,
      transactions: transactions,
    );
  }

  DashboardModel _rebuild({
    required UserModel user,
    required List<BeneficiaryModel> beneficiaries,
    required List<TransactionModel> transactions,
  }) {
    final now = DateTime.now();
    final monthly = transactions.where(
      (item) =>
          item.createdAt.year == now.year && item.createdAt.month == now.month,
    );
    final spentById = <String, double>{};
    var total = 0.0;
    for (final item in monthly) {
      spentById[item.beneficiaryId] =
          (spentById[item.beneficiaryId] ?? 0) + item.amount;
      total += item.amount;
    }

    return DashboardModel(
      user: user,
      beneficiaries: beneficiaries
          .map(
            (item) => BeneficiaryModel(
              id: item.id,
              nickname: item.nickname,
              phone: item.phone,
              monthlySpent: spentById[item.id] ?? 0,
            ),
          )
          .toList(),
      transactions: [...transactions]
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
      monthlyTotalSpent: total,
      isOffline: false,
    );
  }

  Map<String, dynamic> _toStorage(DashboardModel data) => {
    'user': data.user is UserModel
        ? (data.user as UserModel).toJson()
        : UserModel(
            id: data.user.id,
            name: data.user.name,
            balance: data.user.balance,
            isVerified: data.user.isVerified,
          ).toJson(),
    'beneficiaries': data.beneficiaries
        .map(
          (item) => BeneficiaryModel(
            id: item.id,
            nickname: item.nickname,
            phone: item.phone,
            monthlySpent: item.monthlySpent,
          ).toJson(),
        )
        .toList(),
    'transactions': data.transactions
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
    'monthlyTotalSpent': data.monthlyTotalSpent,
  };
}
