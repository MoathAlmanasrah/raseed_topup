part of 'dashboard_bloc.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class DashboardStarted extends DashboardEvent {
  const DashboardStarted();
}

class DashboardRefreshed extends DashboardEvent {
  const DashboardRefreshed();
}

class DashboardVerificationToggled extends DashboardEvent {
  const DashboardVerificationToggled(this.isVerified);

  final bool isVerified;

  @override
  List<Object?> get props => [isVerified];
}
