import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/config/app_error.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/params/topup_params.dart';
import '../../domain/usecases/topup_usecase.dart';

class TopUpState extends Equatable {
  const TopUpState({
    this.amount,
    this.isSubmitting = false,
    this.transaction,
    this.message,
  });

  final double? amount;
  final bool isSubmitting;
  final TransactionEntity? transaction;
  final String? message;

  TopUpState copyWith({
    double? amount,
    bool? isSubmitting,
    TransactionEntity? transaction,
    String? message,
  }) {
    return TopUpState(
      amount: amount ?? this.amount,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      transaction: transaction ?? this.transaction,
      message: message,
    );
  }

  @override
  List<Object?> get props => [amount, isSubmitting, transaction, message];
}

class TopUpCubit extends Cubit<TopUpState> {
  TopUpCubit(this._useCase) : super(const TopUpState());

  final TopUpUseCase _useCase;

  void selectAmount(double amount) =>
      emit(state.copyWith(amount: amount, message: null));

  Future<void> submit(String beneficiaryId) async {
    final amount = state.amount;
    if (amount == null) {
      emit(state.copyWith(message: AppError.chooseAmount));
      return;
    }
    emit(state.copyWith(isSubmitting: true, message: null));
    final result = await _useCase(
      TopUpParams(beneficiaryId: beneficiaryId, amount: amount),
    );
    result.fold(
      (error) => emit(state.copyWith(isSubmitting: false, message: error)),
      (transaction) =>
          emit(state.copyWith(isSubmitting: false, transaction: transaction)),
    );
  }
}
