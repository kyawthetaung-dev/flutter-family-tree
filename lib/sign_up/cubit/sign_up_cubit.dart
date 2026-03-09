import 'package:authentication_repository/authentication_repository.dart';
import 'package:database_repository/database_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:family_tree/authentication/authentication.dart';
import 'package:formz/formz.dart';

import '../../formz_status.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this._authenticationRepository, this._dataBaseRepository)
      : super(const SignUpState());

  final AuthenticationRepository _authenticationRepository;
  final DataBaseRepository _dataBaseRepository;

  void emailChanged(String value) {
    final email = Email.dirty(value);
    emit(state.copyWith(
      email: email,
      status: Formz.validate([
        email,
        state.password,
        state.confirmedPassword,
      ])
          ? FormzStatus.valid
          : FormzStatus.invalid,
    ));
  }

  void passwordChanged(String value) {
    final password = Password.dirty(value);
    final confirmedPassword = ConfirmedPassword.dirty(
      password: password.value,
      value: state.confirmedPassword.value,
    );
    emit(state.copyWith(
      password: password,
      confirmedPassword: confirmedPassword,
      status: Formz.validate([
        state.email,
        password,
        state.confirmedPassword,
      ])
          ? FormzStatus.valid
          : FormzStatus.invalid,
    ));
  }

  void confirmedPasswordChanged(String value) {
    final confirmedPassword = ConfirmedPassword.dirty(
      password: state.password.value,
      value: value,
    );
    emit(state.copyWith(
      confirmedPassword: confirmedPassword,
      status: Formz.validate([
        state.email,
        state.password,
        confirmedPassword,
      ])
          ? FormzStatus.valid
          : FormzStatus.invalid,
    ));
  }

  Future<void> signUpFormSubmitted() async {
    if (!state.status.isValid) return;
    emit(state.copyWith(status: FormzStatus.submissionInProgress));
    try {
      await _authenticationRepository.signUp(
        email: state.email.value,
        password: state.password.value,
      );
      final user = _authenticationRepository.getCurrentUser;
      final userUid = _authenticationRepository.getCurrentUserUid;
      if (user != null && userUid != null) {
        await _dataBaseRepository.insertUser(user: user, uid: userUid);
      }
      emit(state.copyWith(status: FormzStatus.submissionSuccess));
    } on Exception {
      emit(state.copyWith(status: FormzStatus.submissionFailure));
    }
  }
}
