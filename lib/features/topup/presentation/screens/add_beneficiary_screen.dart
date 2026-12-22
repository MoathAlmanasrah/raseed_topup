import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/config/app_constants.dart';
import '../../../../core/config/app_error.dart';
import '../../../../core/config/injection_container.dart';
import '../../../../core/l10n/error_localizer.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/uae_phone.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/usecases/topup_rules.dart';
import '../bloc/add_beneficiary_cubit.dart';

class AddBeneficiaryScreen extends StatelessWidget {
  const AddBeneficiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AddBeneficiaryCubit>(),
      child: const _AddBeneficiaryView(),
    );
  }
}

class _AddBeneficiaryView extends StatefulWidget {
  const _AddBeneficiaryView();

  @override
  State<_AddBeneficiaryView> createState() => _AddBeneficiaryViewState();
}

class _AddBeneficiaryViewState extends State<_AddBeneficiaryView> {
  final _formKey = GlobalKey<FormState>();
  final _nickname = TextEditingController();
  final _phone = TextEditingController();

  @override
  void dispose() {
    _nickname.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.pagePadding(context);
    final l10n = context.l10n;
    return AppScaffold(
      title: l10n.newBeneficiary,
      body: BlocConsumer<AddBeneficiaryCubit, AddBeneficiaryState>(
        listener: (context, state) {
          if (state.success) Navigator.of(context).pop(true);
          if (state.message != null) {
            AppSnackBar.show(
              context,
              ErrorLocalizer.message(l10n, state.message),
            );
          }
        },
        builder: (context, state) {
          return Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: ListView(
                padding: EdgeInsets.fromLTRB(padding, 12, padding, 32),
                children: [
                  Text(
                    l10n.saveUaeNumber,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.beneficiaryHint,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      children: [
                        AppTextField(
                          controller: _nickname,
                          label: l10n.nickname,
                          hint: l10n.nicknameHint,
                          maxLength: AppConstants.maxNicknameLength,
                          textInputAction: TextInputAction.next,
                          textCapitalization: TextCapitalization.words,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(
                              AppConstants.maxNicknameLength,
                            ),
                          ],
                          validator: (value) {
                            final error = TopUpRules.validateNickname(
                              value ?? '',
                            );
                            return error == null
                                ? null
                                : ErrorLocalizer.message(l10n, error);
                          },
                        ),
                        const SizedBox(height: 14),
                        AppTextField(
                          controller: _phone,
                          label: l10n.uaeMobile,
                          hint: l10n.uaeMobileHint,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.done,
                          textDirection: TextDirection.ltr,
                          inputFormatters: [UaePhoneInputFormatter()],
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return ErrorLocalizer.message(
                                l10n,
                                AppError.phoneRequired,
                              );
                            }
                            if (!UaePhone.isValid(value)) {
                              return ErrorLocalizer.message(
                                l10n,
                                AppError.phoneInvalid,
                              );
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  PrimaryButton(
                    label: l10n.saveBeneficiary,
                    loading: state.isSubmitting,
                    onPressed: () {
                      if (!_formKey.currentState!.validate()) return;
                      context.read<AddBeneficiaryCubit>().submit(
                        nickname: _nickname.text,
                        phone: _phone.text,
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
