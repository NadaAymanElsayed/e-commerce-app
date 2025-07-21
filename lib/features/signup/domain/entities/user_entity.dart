import 'package:cloud_firestore/cloud_firestore.dart';

class UserEntity {
  final String uId;
  final String fullName;
  final String userName;
  final String phone;
  final String email;

  UserEntity({
    required this.uId,
    required this.fullName,
    required this.userName,
    required this.phone,
    required this.email,
  });

  Map<String, dynamic> toMap() {
    return {
      'uId': uId,
      'fullName': fullName,
      'userName': userName,
      'phone': phone,
      'email': email,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}