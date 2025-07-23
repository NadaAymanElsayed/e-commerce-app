import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/features/signup/domain/entities/user_entity.dart';
import 'package:markiti_store/features/signup/domain/repos/auth_repo.dart';

part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  SignupCubit(this.authRepo) : super(SignupInitial());

  final AuthRepo authRepo;

  Future<void> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
    required String userName,
    required String phone,
  }) async {
    emit(SignupLoading());

    final result = await authRepo.createUserWithEmailAndPassword(
      email: email,
      password: password,
      fullName: fullName,
      userName: userName,
      phone: phone,
    );

    result.fold(
      (failure) => emit(SignupFailure(errMessage: failure.message)),
      (user) => emit(SignupSuccess(userEntity: user)),
    );
  }
}
