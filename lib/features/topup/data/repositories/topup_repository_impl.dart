import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/config/app_constants.dart';
import '../../../../core/config/app_error.dart';
import '../../../../core/network/api_exception.dart';
import '../../domain/entities/beneficiary_entity.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/params/add_beneficiary_params.dart';
import '../../domain/params/topup_params.dart';
import '../../domain/repositories/topup_repository.dart';
import '../datasource/topup_remote_datasource.dart';
import '../models/dashboard_model.dart';

class TopUpRepositoryImpl implements TopUpRepository {
  TopUpRepositoryImpl(this._remote, this._prefs);

  final TopUpRemoteDataSource _remote;
  final SharedPreferences _prefs;

  @override
  Future<Either<String, DashboardEntity>> getDashboard() async {
    try {
      final data = await _remote.getDashboard();
      await _prefs.setString(AppConstants.cacheKey, jsonEncode(data.toJson()));
      return Right(data);
    } on NetworkException {
      final cached = _readCache();
      if (cached != null) {
        return Right(DashboardModel.fromJson(cached, isOffline: true));
      }
      return const Left(AppError.offlineNoCache);
    } on ApiException catch (error) {
      return Left(error.message);
    } catch (_) {
      return const Left(AppError.loadFailed);
    }
  }

  @override
  Future<Either<String, BeneficiaryEntity>> addBeneficiary(
    AddBeneficiaryParams params,
  ) async {
    try {
      return Right(await _remote.addBeneficiary(params));
    } on NetworkException {
      return const Left(AppError.offlineAction);
    } on ApiException catch (error) {
      return Left(error.message);
    } catch (_) {
      return const Left(AppError.addFailed);
    }
  }

  @override
  Future<Either<String, TransactionEntity>> topUp(TopUpParams params) async {
    try {
      return Right(await _remote.topUp(params));
    } on NetworkException {
      return const Left(AppError.offlineTopUp);
    } on ApiException catch (error) {
      return Left(error.message);
    } catch (_) {
      return const Left(AppError.topUpFailed);
    }
  }

  @override
  Future<Either<String, Unit>> setVerified(bool isVerified) async {
    try {
      await _remote.setVerified(isVerified);
      return const Right(unit);
    } on NetworkException {
      return const Left(AppError.offlineAction);
    } on ApiException catch (error) {
      return Left(error.message);
    } catch (_) {
      return const Left(AppError.verifyFailed);
    }
  }

  Map<String, dynamic>? _readCache() {
    final raw = _prefs.getString(AppConstants.cacheKey);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }
}
