import 'package:dartz/dartz.dart';

import '../entities/beneficiary_entity.dart';
import '../entities/dashboard_entity.dart';
import '../entities/transaction_entity.dart';
import '../params/add_beneficiary_params.dart';
import '../params/topup_params.dart';

abstract class TopUpRepository {
  Future<Either<String, DashboardEntity>> getDashboard();
  Future<Either<String, BeneficiaryEntity>> addBeneficiary(
    AddBeneficiaryParams params,
  );
  Future<Either<String, TransactionEntity>> topUp(TopUpParams params);
  Future<Either<String, Unit>> setVerified(bool isVerified);
}
