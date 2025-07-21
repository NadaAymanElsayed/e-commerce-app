import 'package:dartz/dartz.dart';

import 'package:markiti_store/core/errors/failures.dart';

import 'package:markiti_store/features/signup/domain/entities/user_entity.dart';

import '../../domain/repos/auth_repo.dart';

class AuthRepoImpl extends AuthRepo {
  @override
  Future<Either<Failure, UserEntity>> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
    required String userName,
    required String phone,
  }) {
    // TODO: implement createUserWithEmailAndPassword
    throw UnimplementedError();
  }
}
