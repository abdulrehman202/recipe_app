import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:recipe_app/Service/Notifications/notification_service.dart';
import 'package:recipe_app/View/all_libs.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserAuth {
  Future<Either<String, String>> registerUser(String email, password) async {
    try {
      UserCredential res = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      try {
        // await Supabase.instance.client.auth
        //     .signUp(email: email, password: password);
        await Supabase.instance.client.auth
            .signInWithPassword(email: email, password: password);
      } catch (e) {}
      return Right(res.user!.uid);
    } on FirebaseAuthException catch (e) {
      return Left(e.message ?? 'Error!');
    }
  }

  Future<Either<String, String>> login(String email, password) async {
    try {
      UserCredential loginData = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      try {
        AuthResponse ress = await Supabase.instance.client.auth
            .signInWithPassword(email: email, password: password);
      } catch (e) {}
      NotificationService notificationService = NotificationService();
      await notificationService.registerDevice(loginData.user!.uid);

      return Right(loginData.user!.uid);
    } on FirebaseAuthException catch (e) {
      return Left(e.message ?? 'Error!');
    } catch (e) {
      return Left('Error!');
    }
  }

  Future<Either<String, String>> resetPasswordEmail(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: email,
      );
      return const Right('Email sent!');
    } on FirebaseAuthException catch (e) {
      return Left(e.message ?? 'Error!');
    }
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Trigger the authentication flow
      final GoogleSignInAccount? googleUser =
          await GoogleSignIn.instance.authenticate();

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = googleUser!.authentication;

      // Create a new credential
      final credential =
          GoogleAuthProvider.credential(idToken: googleAuth.idToken);

      // Once signed in, return the UserCredential
      UserCredential uc =
          await FirebaseAuth.instance.signInWithCredential(credential);
      return uc;
    } catch (e) {
      //
    }
  }
}
