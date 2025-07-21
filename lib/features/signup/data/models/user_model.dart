import 'package:firebase_auth/firebase_auth.dart';
import 'package:markiti_store/features/signup/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.uId,
    required super.fullName,
    required super.userName,
    required super.phone,
    required super.email,
  });

  factory UserModel.fromFirebaseUser(User user) {
    return UserModel(
      uId: user.uid,
      fullName: user.displayName ?? '',
      userName: user.displayName ?? '',
      phone: user.phoneNumber ?? '',
      email: user.email ?? '',
    );
  }
}
