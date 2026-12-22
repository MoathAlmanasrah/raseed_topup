import 'package:dartz/dartz.dart';

abstract class UseCase<T, P> {
  Future<Either<String, T>> call(P params);
}

class NoParams {
  const NoParams();
}
