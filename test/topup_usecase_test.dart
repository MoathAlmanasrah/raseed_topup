import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:raseed_topup/core/config/app_error.dart';
import 'package:raseed_topup/features/topup/domain/entities/beneficiary_entity.dart';
import 'package:raseed_topup/features/topup/domain/entities/dashboard_entity.dart';
import 'package:raseed_topup/features/topup/domain/entities/transaction_entity.dart';
import 'package:raseed_topup/features/topup/domain/entities/user_entity.dart';
import 'package:raseed_topup/features/topup/domain/params/topup_params.dart';
import 'package:raseed_topup/features/topup/domain/repositories/topup_repository.dart';
import 'package:raseed_topup/features/topup/domain/usecases/topup_usecase.dart';

class MockTopUpRepository extends Mock implements TopUpRepository {}

void main() {
  late MockTopUpRepository repository;
  late TopUpUseCase useCase;

  const user = UserEntity(
    id: '1',
    name: 'Layan',
    balance: 100,
    isVerified: true,
  );
  const beneficiary = BeneficiaryEntity(
    id: 'b1',
    nickname: 'Mine',
    phone: '+971501234567',
    monthlySpent: 0,
  );
  final transaction = TransactionEntity(
    id: 't1',
    beneficiaryId: 'b1',
    beneficiaryName: 'Mine',
    amount: 20,
    fee: 3,
    createdAt: DateTime(2026, 12, 22),
  );

  setUpAll(() {
    registerFallbackValue(const TopUpParams(beneficiaryId: 'b1', amount: 20));
  });

  setUp(() {
    repository = MockTopUpRepository();
    useCase = TopUpUseCase(repository);
  });

  DashboardEntity dashboard({bool offline = false, double balance = 100}) {
    return DashboardEntity(
      user: user.copyWith(balance: balance),
      beneficiaries: const [beneficiary],
      transactions: const [],
      monthlyTotalSpent: 0,
      isOffline: offline,
    );
  }

  test('rejects top-up while offline', () async {
    when(
      () => repository.getDashboard(),
    ).thenAnswer((_) async => Right(dashboard(offline: true)));

    final result = await useCase(
      const TopUpParams(beneficiaryId: 'b1', amount: 20),
    );

    expect(result, const Left(AppError.offlineTopUp));
    verifyNever(() => repository.topUp(any()));
  });

  test('rejects top-up when balance cannot cover amount and fee', () async {
    when(
      () => repository.getDashboard(),
    ).thenAnswer((_) async => Right(dashboard(balance: 10)));

    final result = await useCase(
      const TopUpParams(beneficiaryId: 'b1', amount: 20),
    );

    expect(result, const Left(AppError.insufficientBalance));
    verifyNever(() => repository.topUp(any()));
  });

  test('submits a valid top-up', () async {
    when(
      () => repository.getDashboard(),
    ).thenAnswer((_) async => Right(dashboard()));
    when(
      () => repository.topUp(any()),
    ).thenAnswer((_) async => Right(transaction));

    final result = await useCase(
      const TopUpParams(beneficiaryId: 'b1', amount: 20),
    );

    expect(result, Right(transaction));
    verify(
      () =>
          repository.topUp(const TopUpParams(beneficiaryId: 'b1', amount: 20)),
    ).called(1);
  });
}
