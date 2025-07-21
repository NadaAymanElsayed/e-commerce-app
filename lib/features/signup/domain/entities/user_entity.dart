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


  toMap() {
    return {
      'uId': uId,
      'fullName': fullName,
      'userName': userName,
      'phone': phone,
      'email': email,
    };
  }
}
