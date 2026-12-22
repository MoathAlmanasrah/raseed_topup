import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:raseed_topup/core/config/app_error.dart';
import 'package:raseed_topup/features/topup/domain/entities/beneficiary_entity.dart';
import 'package:raseed_topup/features/topup/domain/entities/dashboard_entity.dart';
import 'package:raseed_topup/features/topup/domain/entities/user_entity.dart';
import 'package:raseed_topup/features/topup/domain/params/add_beneficiary_params.dart';
import 'package:raseed_topup/features/topup/domain/repositories/topup_repository.dart';
import 'package:raseed_topup/features/topup/domain/usecases/add_beneficiary_usecase.dart';

class MockTopUpRepository extends Mock implements TopUpRepository {}

void main() {
  late MockTopUpRepository repository;
  late AddBeneficiaryUseCase useCase;

  const user = UserEntity(
    id: '1',
    name: 'Layan',
    balance: 100,
    isVerified: true,
  );
  const existing = BeneficiaryEntity(
    id: 'b1',
    nickname: 'Mine',
    phone: '+971501234567',
    monthlySpent: 0,
  );

  setUpAll(() {
    registerFallbackValue(
      const AddBeneficiaryParams(nickname: 'Mine', phone: '+971501234567'),
    );
  });

  setUp(() {
    repository = MockTopUpRepository();
    useCase = AddBeneficiaryUseCase(repository);
  });

  DashboardEntity dashboard(List<BeneficiaryEntity> beneficiaries) {
    return DashboardEntity(
      user: user,
      beneficiaries: beneficiaries,
      transactions: const [],
      monthlyTotalSpent: 0,
      isOffline: false,
    );
  }

  test('rejects an invalid UAE number', () async {
    final result = await useCase(
      const AddBeneficiaryParams(nickname: 'Mine', phone: '12345'),
    );

    expect(result, const Left(AppError.phoneInvalid));
    verifyNever(() => repository.getDashboard());
  });

  test('rejects adding a beneficiary while offline', () async {
    when(() => repository.getDashboard()).thenAnswer(
      (_) async => Right(
        DashboardEntity(
          user: user,
          beneficiaries: const [existing],
          transactions: const [],
          monthlyTotalSpent: 0,
          isOffline: true,
        ),
      ),
    );

    final result = await useCase(
      const AddBeneficiaryParams(nickname: 'Office', phone: '0509876543'),
    );

    expect(result, const Left(AppError.offlineAction));
    verifyNever(() => repository.addBeneficiary(any()));
  });

  test('rejects a duplicate phone number', () async {
    when(
      () => repository.getDashboard(),
    ).thenAnswer((_) async => Right(dashboard(const [existing])));

    final result = await useCase(
      const AddBeneficiaryParams(nickname: 'Mine', phone: '0501234567'),
    );

    expect(result, const Left(AppError.duplicatePhone));
    verifyNever(() => repository.addBeneficiary(any()));
  });

  test('rejects a sixth beneficiary', () async {
    when(() => repository.getDashboard()).thenAnswer(
      (_) async => Right(
        dashboard(const [
          existing,
          BeneficiaryEntity(
            id: 'b2',
            nickname: 'Two',
            phone: '+971521111111',
            monthlySpent: 0,
          ),
          BeneficiaryEntity(
            id: 'b3',
            nickname: 'Three',
            phone: '+971541111111',
            monthlySpent: 0,
          ),
          BeneficiaryEntity(
            id: 'b4',
            nickname: 'Four',
            phone: '+971551111111',
            monthlySpent: 0,
          ),
          BeneficiaryEntity(
            id: 'b5',
            nickname: 'Five',
            phone: '+971561111111',
            monthlySpent: 0,
          ),
        ]),
      ),
    );

    final result = await useCase(
      const AddBeneficiaryParams(nickname: 'Six', phone: '0509876543'),
    );

    expect(result, const Left(AppError.maxBeneficiaries));
    verifyNever(() => repository.addBeneficiary(any()));
  });

  test('normalizes and saves a valid beneficiary', () async {
    const saved = BeneficiaryEntity(
      id: 'b2',
      nickname: 'Office',
      phone: '+971509876543',
      monthlySpent: 0,
    );
    when(
      () => repository.getDashboard(),
    ).thenAnswer((_) async => Right(dashboard(const [existing])));
    when(
      () => repository.addBeneficiary(any()),
    ).thenAnswer((_) async => const Right(saved));

    final result = await useCase(
      const AddBeneficiaryParams(nickname: ' Office ', phone: '050 987 6543'),
    );

    expect(result, const Right(saved));
    verify(
      () => repository.addBeneficiary(
        const AddBeneficiaryParams(nickname: 'Office', phone: '+971509876543'),
      ),
    ).called(1);
  });
}
