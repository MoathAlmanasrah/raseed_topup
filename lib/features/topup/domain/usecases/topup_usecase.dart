import 'package:dartz/dartz.dart';

import '../../../../core/config/app_error.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/beneficiary_entity.dart';
import '../entities/transaction_entity.dart';
import '../params/topup_params.dart';
import '../repositories/topup_repository.dart';
import 'topup_rules.dart';

class TopUpUseCase extends UseCase<TransactionEntity, TopUpParams> {
  TopUpUseCase(this._repository);

  final TopUpRepository _repository;

  @override
  Future<Either<String, TransactionEntity>> call(TopUpParams params) async {
    final dashboard = await _repository.getDashboard();
    return dashboard.fold(Left.new, (data) async {
      if (data.isOffline) {
        return const Left(AppError.offlineTopUp);
      }

      BeneficiaryEntity? beneficiary;
      for (final item in data.beneficiaries) {
        if (item.id == params.beneficiaryId) {
          beneficiary = item;
          break;
        }
      }
      if (beneficiary == null) {
        return const Left(AppError.beneficiaryNotFound);
      }

      final error = TopUpRules.validateTopUp(
        user: data.user,
        beneficiary: beneficiary,
        amount: params.amount,
        monthlyTotalSpent: data.monthlyTotalSpent,
      );
      if (error != null) return Left(error);

      return _repository.topUp(params);
    });
  }
}
