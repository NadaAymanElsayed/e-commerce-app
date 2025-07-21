import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:markiti_store/core/errors/custom_exceptions.dart';
import 'package:markiti_store/core/errors/failures.dart';
import 'package:markiti_store/core/services/database_service.dart';
import 'package:markiti_store/core/services/firebase_auth_services.dart';
import 'package:markiti_store/core/utils/backend_endpoint.dart';
import 'package:markiti_store/features/signup/data/models/user_model.dart';
import 'package:markiti_store/features/signup/domain/entities/user_entity.dart';
import 'package:markiti_store/features/signup/domain/repos/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepoImpl extends AuthRepo {
  final FirebaseAuthServices firebaseAuthServices;
  final DatabaseService databaseService;

  AuthRepoImpl({
    required this.databaseService,
    required this.firebaseAuthServices,
  });

  @override
  Future<Either<Failure, UserEntity>> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
    required String userName,
    required String phone,
  }) async {

    try {
      final user = await firebaseAuthServices.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final userEntity = UserModel.fromFirebaseUser(
        user: user,
        fullName: fullName,
        userName: userName,
        phone: phone,
      );

      await addUserDate(user: userEntity);

      return right(userEntity);

    } on FirebaseAuthException catch (e) {

      log('FirebaseAuthException: ${e.message}');
      return left(ServerFailure(e.message ?? 'Authentication failed'));

    } on CustomExceptions catch (e) {

      return left(ServerFailure(e.message));

    } catch (e) {

      log(
          'Exception in AuthRepoImpl.createUserWithEmailAndPassword: ${e.toString()}'
      );

      return left(ServerFailure('An error occurred, please try again later.'));
    }
  }

  @override
  Future<void> addUserDate({required UserEntity user}) async {
    try {
      await databaseService.addData(
        path: BackendEndpoint.addUserData,
        data: user.toMap(),
        documentId: user.uId,
      );
    } catch (e) {

      log('Error adding user data: $e');

      throw CustomExceptions(message: 'Failed to save user data');

    }
  }
}
