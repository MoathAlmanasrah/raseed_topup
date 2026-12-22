import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/topup/data/datasource/mock_topup_store.dart';
import '../../features/topup/data/datasource/topup_remote_datasource.dart';
import '../../features/topup/data/repositories/topup_repository_impl.dart';
import '../../features/topup/domain/repositories/topup_repository.dart';
import '../../features/topup/domain/usecases/add_beneficiary_usecase.dart';
import '../../features/topup/domain/usecases/get_dashboard_usecase.dart';
import '../../features/topup/domain/usecases/set_verified_usecase.dart';
import '../../features/topup/domain/usecases/topup_usecase.dart';
import '../../features/topup/presentation/bloc/add_beneficiary_cubit.dart';
import '../../features/topup/presentation/bloc/dashboard_bloc.dart';
import '../../features/topup/presentation/bloc/topup_cubit.dart';
import '../language/language_cubit.dart';
import '../theme/theme_cubit.dart';

final GetIt getIt = GetIt.instance;

class DependencyInjectionInit {
  static final DependencyInjectionInit _singleton = DependencyInjectionInit._();

  factory DependencyInjectionInit() => _singleton;

  DependencyInjectionInit._();

  Future<void> registerSingletons() async {
    final prefs = await SharedPreferences.getInstance();
    getIt.registerLazySingleton(() => prefs);
    getIt.registerLazySingleton(
      () => Dio(BaseOptions(baseUrl: 'https://mock.raseed.local')),
    );
    getIt.registerLazySingleton(Connectivity.new);
    getIt.registerLazySingleton(() => MockTopUpStore(getIt()));
    getIt.registerLazySingleton<TopUpRemoteDataSource>(
      () => TopUpRemoteDataSourceImpl(
        dio: getIt(),
        store: getIt(),
        connectivity: getIt(),
      ),
    );
    getIt.registerLazySingleton<TopUpRepository>(
      () => TopUpRepositoryImpl(getIt(), getIt()),
    );
    getIt.registerLazySingleton(() => GetDashboardUseCase(getIt()));
    getIt.registerLazySingleton(() => AddBeneficiaryUseCase(getIt()));
    getIt.registerLazySingleton(() => TopUpUseCase(getIt()));
    getIt.registerLazySingleton(() => SetVerifiedUseCase(getIt()));
    getIt.registerFactory(() => ThemeCubit(getIt()));
    getIt.registerFactory(() => LanguageCubit(getIt()));
    getIt.registerFactory(() => DashboardBloc(getIt(), getIt()));
    getIt.registerFactory(() => AddBeneficiaryCubit(getIt()));
    getIt.registerFactory(() => TopUpCubit(getIt()));
  }
}
