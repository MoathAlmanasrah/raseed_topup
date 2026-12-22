import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/params/add_beneficiary_params.dart';
import '../../domain/usecases/add_beneficiary_usecase.dart';

class AddBeneficiaryState extends Equatable {
  const AddBeneficiaryState({
    this.isSubmitting = false,
    this.success = false,
    this.message,
  });

  final bool isSubmitting;
  final bool success;
  final String? message;

  @override
  List<Object?> get props => [isSubmitting, success, message];
}

class AddBeneficiaryCubit extends Cubit<AddBeneficiaryState> {
  AddBeneficiaryCubit(this._useCase) : super(const AddBeneficiaryState());

  final AddBeneficiaryUseCase _useCase;

  Future<void> submit({required String nickname, required String phone}) async {
    emit(const AddBeneficiaryState(isSubmitting: true));
    final result = await _useCase(
      AddBeneficiaryParams(nickname: nickname, phone: phone),
    );
    result.fold(
      (error) => emit(AddBeneficiaryState(message: error)),
      (_) => emit(const AddBeneficiaryState(success: true)),
    );
  }
}
