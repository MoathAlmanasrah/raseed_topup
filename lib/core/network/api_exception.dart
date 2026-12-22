import '../config/app_error.dart';

class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

class NetworkException extends ApiException {
  const NetworkException([super.message = AppError.offlineNoCache]);
}

class ServerException extends ApiException {
  const ServerException([super.message = AppError.generic]);
}
