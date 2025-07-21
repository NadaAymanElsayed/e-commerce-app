import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:markiti_store/core/errors/custom_exceptions.dart';

class FirebaseAuthServices {

  Future<User> createUserWithEmailAndPassword({
    required String email,
    required password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      return credential.user!;
    } on FirebaseAuthException catch (e) {

      log('Exception in firebaseAuthServices.createUserWithEmailAndPassword: ${e.toString()}');

      if (e.code == 'weak-password') {
        throw CustomExceptions(message: 'The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        throw CustomExceptions(
          message: 'The account already exists for that email.',
        );
      } else {
        throw CustomExceptions(message: 'An error occurred, please try again.');
      }
    } catch (e) {

      log('Exception in firebaseAuthServices.createUserWithEmailAndPassword: ${e.toString()}');

      throw CustomExceptions(message: 'An error occurred, please try again.');
    }
  }
}
