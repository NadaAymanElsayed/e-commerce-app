import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:markiti_store/core/errors/custom_exceptions.dart';
import 'package:markiti_store/core/errors/failures.dart';
import 'package:markiti_store/core/services/firebase_auth_services.dart';
import 'package:markiti_store/features/signup/data/models/user_model.dart';
import 'package:markiti_store/features/signup/domain/entities/user_entity.dart';
import 'package:markiti_store/features/signup/domain/repos/auth_repo.dart';

class AuthRepoImpl extends AuthRepo {
  final FirebaseAuthServices firebaseAuthServices;

  AuthRepoImpl({required this.firebaseAuthServices});

  @override
  Future<Either<Failure, UserEntity>> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
    required String userName,
    required String phone,
  }) async {

    try {
      var user = await firebaseAuthServices.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      return right(UserModel.fromFirebaseUser(user));
    } on CustomExceptions catch (e) {
      return left(ServerFailure(e.message));

    } catch (e) {

      log('Exception in AuthRepoImpl.createUserWithEmailAndPassword: ${e.toString()}');

      return left(ServerFailure('An error occurred, please try again later.'));
    }
  }


  Future addUserDate({required UserEntity user}) async {}
}
