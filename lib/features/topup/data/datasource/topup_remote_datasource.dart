import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

import '../../../../core/config/app_constants.dart';
import '../../../../core/config/app_error.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/utils/uae_phone.dart';
import '../../domain/params/add_beneficiary_params.dart';
import '../../domain/params/topup_params.dart';
import '../../domain/usecases/topup_rules.dart';
import '../models/beneficiary_model.dart';
import '../models/dashboard_model.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';
import 'mock_topup_store.dart';

abstract class TopUpRemoteDataSource {
  Future<DashboardModel> getDashboard();
  Future<BeneficiaryModel> addBeneficiary(AddBeneficiaryParams params);
  Future<TransactionModel> topUp(TopUpParams params);
  Future<void> setVerified(bool isVerified);
}

class TopUpRemoteDataSourceImpl implements TopUpRemoteDataSource {
  TopUpRemoteDataSourceImpl({
    required this._dio,
    required this._store,
    required this._connectivity,
  }) {
    _dio.interceptors.add(InterceptorsWrapper(onRequest: _onMockRequest));
  }

  final Dio _dio;
  final MockTopUpStore _store;
  final Connectivity _connectivity;

  Future<void> _ensureOnline() async {
    final result = await _connectivity.checkConnectivity();
    final offline = result.every((item) => item == ConnectivityResult.none);
    if (offline) {
      throw const NetworkException();
    }
  }

  Future<void> _onMockRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 420));
    try {
      final data = await _handle(options);
      handler.resolve(
        Response<dynamic>(requestOptions: options, statusCode: 200, data: data),
      );
    } on ApiException catch (error) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: error,
          message: error.message,
          type: DioExceptionType.badResponse,
        ),
      );
    }
  }

  Future<dynamic> _handle(RequestOptions options) async {
    final path = options.path;
    final store = await _store.read();

    if (options.method == 'GET' && path == '/user/dashboard') {
      return store.toJson();
    }

    if (options.method == 'POST' && path == '/beneficiaries') {
      final body = Map<String, dynamic>.from(options.data as Map);
      final nickname = (body['nickname'] as String).trim();
      final phone = UaePhone.normalize(body['phone'] as String);
      final nicknameError = TopUpRules.validateNickname(nickname);
      if (nicknameError != null) {
        throw ApiException(nicknameError);
      }
      if (phone == null) {
        throw const ApiException(AppError.phoneInvalid);
      }
      if (store.beneficiaries.length >= AppConstants.maxBeneficiaries) {
        throw const ApiException(AppError.maxBeneficiaries);
      }
      if (store.beneficiaries.any((item) => item.phone == phone)) {
        throw const ApiException(AppError.duplicatePhone);
      }
      final beneficiary = BeneficiaryModel(
        id: 'b${DateTime.now().millisecondsSinceEpoch}',
        nickname: nickname,
        phone: phone,
        monthlySpent: 0,
      );
      final next = _store.rebuild(
        user: store.user as UserModel,
        beneficiaries: [
          ...store.beneficiaries.map(_asBeneficiary),
          beneficiary,
        ],
        transactions: store.transactions.map(_asTransaction).toList(),
      );
      await _store.save(next);
      return beneficiary.toJson();
    }

    if (options.method == 'POST' && path == '/topup') {
      final body = Map<String, dynamic>.from(options.data as Map);
      final beneficiaryId = body['beneficiaryId'] as String;
      final amount = (body['amount'] as num).toDouble();
      final beneficiary = store.beneficiaries
          .cast<BeneficiaryModel?>()
          .firstWhere((item) => item?.id == beneficiaryId, orElse: () => null);
      if (beneficiary == null) {
        throw const ApiException(AppError.beneficiaryNotFound);
      }

      final ruleError = TopUpRules.validateTopUp(
        user: store.user,
        beneficiary: beneficiary,
        amount: amount,
        monthlyTotalSpent: store.monthlyTotalSpent,
      );
      if (ruleError != null) {
        throw ApiException(ruleError);
      }

      final transaction = TransactionModel(
        id: 't${DateTime.now().millisecondsSinceEpoch}',
        beneficiaryId: beneficiary.id,
        beneficiaryName: beneficiary.nickname,
        amount: amount,
        fee: AppConstants.topUpFee,
        createdAt: DateTime.now(),
      );
      final user = store.user as UserModel;
      final next = _store.rebuild(
        user: UserModel(
          id: user.id,
          name: user.name,
          balance: user.balance - transaction.total,
          isVerified: user.isVerified,
        ),
        beneficiaries: store.beneficiaries.map(_asBeneficiary).toList(),
        transactions: [...store.transactions.map(_asTransaction), transaction],
      );
      await _store.save(next);
      return transaction.toJson();
    }

    if (options.method == 'POST' && path == '/user/verified') {
      final body = Map<String, dynamic>.from(options.data as Map);
      final user = store.user as UserModel;
      final next = _store.rebuild(
        user: UserModel(
          id: user.id,
          name: user.name,
          balance: user.balance,
          isVerified: body['isVerified'] as bool,
        ),
        beneficiaries: store.beneficiaries.map(_asBeneficiary).toList(),
        transactions: store.transactions.map(_asTransaction).toList(),
      );
      await _store.save(next);
      return next.user is UserModel ? (next.user as UserModel).toJson() : {};
    }

    throw const ServerException();
  }

  BeneficiaryModel _asBeneficiary(dynamic item) {
    return BeneficiaryModel(
      id: item.id as String,
      nickname: item.nickname as String,
      phone: item.phone as String,
      monthlySpent: item.monthlySpent as double,
    );
  }

  TransactionModel _asTransaction(dynamic item) {
    return TransactionModel(
      id: item.id as String,
      beneficiaryId: item.beneficiaryId as String,
      beneficiaryName: item.beneficiaryName as String,
      amount: item.amount as double,
      fee: item.fee as double,
      createdAt: item.createdAt as DateTime,
    );
  }

  Future<Response<dynamic>> _request(
    Future<Response<dynamic>> Function() send,
  ) async {
    await _ensureOnline();
    try {
      return await send();
    } on DioException catch (error) {
      final inner = error.error;
      if (inner is ApiException) throw inner;
      throw const ServerException();
    }
  }

  @override
  Future<DashboardModel> getDashboard() async {
    final response = await _request(() => _dio.get<dynamic>('/user/dashboard'));
    return DashboardModel.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  @override
  Future<BeneficiaryModel> addBeneficiary(AddBeneficiaryParams params) async {
    final response = await _request(
      () => _dio.post<dynamic>(
        '/beneficiaries',
        data: {'nickname': params.nickname, 'phone': params.phone},
      ),
    );
    return BeneficiaryModel.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  @override
  Future<TransactionModel> topUp(TopUpParams params) async {
    final response = await _request(
      () => _dio.post<dynamic>(
        '/topup',
        data: {'beneficiaryId': params.beneficiaryId, 'amount': params.amount},
      ),
    );
    return TransactionModel.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  @override
  Future<void> setVerified(bool isVerified) async {
    await _request(
      () => _dio.post<dynamic>(
        '/user/verified',
        data: {'isVerified': isVerified},
      ),
    );
  }
}
