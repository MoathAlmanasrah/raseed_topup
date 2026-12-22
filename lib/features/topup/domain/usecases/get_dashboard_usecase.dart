import 'package:dartz/dartz.dart';

import '../../../../core/usecases/usecase.dart';
import '../entities/dashboard_entity.dart';
import '../repositories/topup_repository.dart';

class GetDashboardUseCase extends UseCase<DashboardEntity, NoParams> {
  GetDashboardUseCase(this._repository);

  final TopUpRepository _repository;

  @override
  Future<Either<String, DashboardEntity>> call(NoParams params) {
    return _repository.getDashboard();
  }
}
