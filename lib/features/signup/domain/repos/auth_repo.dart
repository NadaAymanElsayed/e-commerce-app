import 'package:dartz/dartz.dart';
import 'package:markiti_store/core/errors/failures.dart';
import 'package:markiti_store/features/signup/domain/entities/user_entity.dart';

abstract class AuthRepo {
  Future<Either<Failure, UserEntity>> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
    required String userName,
    required String phone,
  });

  Future addUserDate({required UserEntity user});
}
