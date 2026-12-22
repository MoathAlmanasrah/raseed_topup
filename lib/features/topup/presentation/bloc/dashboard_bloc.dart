import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../domain/usecases/get_dashboard_usecase.dart';
import '../../domain/usecases/set_verified_usecase.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc(this._getDashboard, this._setVerified)
    : super(const DashboardState.initial()) {
    on<DashboardStarted>(_onStarted);
    on<DashboardRefreshed>(_onStarted);
    on<DashboardVerificationToggled>(_onVerificationToggled);
  }

  final GetDashboardUseCase _getDashboard;
  final SetVerifiedUseCase _setVerified;

  Future<void> _onStarted(
    DashboardEvent event,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(status: DashboardStatus.loading, message: null));
    final result = await _getDashboard(const NoParams());
    result.fold(
      (error) =>
          emit(state.copyWith(status: DashboardStatus.failure, message: error)),
      (data) => emit(
        state.copyWith(
          status: DashboardStatus.success,
          data: data,
          message: null,
        ),
      ),
    );
  }

  Future<void> _onVerificationToggled(
    DashboardVerificationToggled event,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(status: DashboardStatus.loading, message: null));
    final result = await _setVerified(event.isVerified);
    await result.fold(
      (error) async =>
          emit(state.copyWith(status: DashboardStatus.success, message: error)),
      (_) async => add(const DashboardRefreshed()),
    );
  }
}
