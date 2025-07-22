import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

import '../errors/custom_exceptions.dart';

class FirebaseAuthServices {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future<User> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {

    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      return userCredential.user!;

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