import 'package:dartz/dartz.dart';

import '../../../../core/config/app_constants.dart';
import '../../../../core/config/app_error.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/uae_phone.dart';
import '../entities/beneficiary_entity.dart';
import '../params/add_beneficiary_params.dart';
import '../repositories/topup_repository.dart';
import 'topup_rules.dart';

class AddBeneficiaryUseCase
    extends UseCase<BeneficiaryEntity, AddBeneficiaryParams> {
  AddBeneficiaryUseCase(this._repository);

  final TopUpRepository _repository;

  @override
  Future<Either<String, BeneficiaryEntity>> call(
    AddBeneficiaryParams params,
  ) async {
    final nicknameError = TopUpRules.validateNickname(params.nickname);
    if (nicknameError != null) return Left(nicknameError);

    final phone = UaePhone.normalize(params.phone);
    if (params.phone.trim().isEmpty) {
      return const Left(AppError.phoneRequired);
    }
    if (phone == null) {
      return const Left(AppError.phoneInvalid);
    }

    final dashboard = await _repository.getDashboard();
    return dashboard.fold(Left.new, (data) async {
      if (data.isOffline) {
        return const Left(AppError.offlineAction);
      }
      if (data.beneficiaries.length >= AppConstants.maxBeneficiaries) {
        return const Left(AppError.maxBeneficiaries);
      }
      final exists = data.beneficiaries.any((item) => item.phone == phone);
      if (exists) {
        return const Left(AppError.duplicatePhone);
      }
      return _repository.addBeneficiary(
        AddBeneficiaryParams(nickname: params.nickname.trim(), phone: phone),
      );
    });
  }
}
