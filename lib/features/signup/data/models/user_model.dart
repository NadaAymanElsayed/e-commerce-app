import 'package:markiti_store/features/signup/domain/entities/user_entity.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.uId,
    required super.fullName,
    required super.userName,
    required super.phone,
    required super.email,
  });

  factory UserModel.fromFirebaseUser({
    required User user,
    required String fullName,
    required String userName,
    required String phone,
  }) {

    return UserModel(
      uId: user.uid,
      fullName: fullName,
      userName: userName,
      phone: phone,
      email: user.email ?? '',
    );
  }
}