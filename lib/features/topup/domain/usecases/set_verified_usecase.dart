import 'package:dartz/dartz.dart';

import '../../../../core/usecases/usecase.dart';
import '../repositories/topup_repository.dart';

class SetVerifiedUseCase extends UseCase<Unit, bool> {
  SetVerifiedUseCase(this._repository);

  final TopUpRepository _repository;

  @override
  Future<Either<String, Unit>> call(bool params) {
    return _repository.setVerified(params);
  }
}
