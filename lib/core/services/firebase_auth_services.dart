import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../errors/custom_exceptions.dart';

class FirebaseAuthServices {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future<User> createUserWithEmailAndPassword({
    required String email,
    required String password,}) async {
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      return userCredential.user!;
    } on FirebaseAuthException catch (e) {
      log(
        'Exception in firebaseAuthServices.createUserWithEmailAndPassword: ${e.toString()}',
      );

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
      log(
        'Exception in firebaseAuthServices.createUserWithEmailAndPassword: ${e.toString()}',
      );

      throw CustomExceptions(message: 'An error occurred, please try again.');
    }
  }


  Future<Either<String,UserCredential>>loginWithEmailAndPassword(String email,String password)async{
    try{
      UserCredential credential =await _firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
      return Right(credential);
    }on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
      }
      return Left(e.message ?? "An error occurred");
    }
  }

  Future<Either<String,UserCredential>?>loginWithGoogle()async{
    try {
      // Trigger authentication dialog
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) return null; // User canceled login

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in
      return  Right(await FirebaseAuth.instance.signInWithCredential(credential));
    } catch (e) {

      return Left(e.toString());
    }
  }

  Future<Either<String,UserCredential>?> loginWithFacebook() async {
    // Trigger the sign-in flow
    final LoginResult loginResult = await FacebookAuth.instance.login();

    // Create a credential from the access token
    final OAuthCredential facebookAuthCredential = FacebookAuthProvider.credential(loginResult.accessToken!.tokenString);

    // Once signed in, return the UserCredential
    return Right( await FirebaseAuth.instance.signInWithCredential(facebookAuthCredential));
  }


}
