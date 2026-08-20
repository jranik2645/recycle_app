import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:recycle_app/pages/bottomNav/bottomnav.dart';
import 'package:recycle_app/services/shared_pref.dart';

class AuthMethods {
  final FirebaseAuth auth = FirebaseAuth.instance;

  getCurrentUser() async {
    return auth.currentUser;
  }

  signInWithGoogle(BuildContext context) async {
    final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
    final GoogleSignIn googleSignIn = GoogleSignIn();

    try {
      final GoogleSignInAccount? googleSignInAccount =
          await googleSignIn.signIn();

      if (googleSignInAccount != null) {
        final GoogleSignInAuthentication googleSignInAuthentication =
            await googleSignInAccount.authentication;

        final AuthCredential credential = GoogleAuthProvider.credential(
          idToken: googleSignInAuthentication.idToken,
          accessToken: googleSignInAuthentication.accessToken,
        );

        UserCredential result =
            await firebaseAuth.signInWithCredential(credential);

        User? userDetails = result.user;

        if (userDetails != null) {
          await SharedpreferenceHelper().saveUserEmail(userDetails.email ?? "");
          await SharedpreferenceHelper().saveUserId(userDetails.uid);
          await SharedpreferenceHelper()
              .saveUserImage(userDetails.photoURL ?? "");
          await SharedpreferenceHelper()
              .saveUserName(userDetails.displayName ?? "");

          Map<String, dynamic> userInfoMap = {
            "email": userDetails.email,
            "name": userDetails.displayName,
            "image": userDetails.photoURL,
            "Id": userDetails.uid,
          };

          await FirebaseFirestore.instance
              .collection('users')
              .doc(userDetails.uid)
              .set(userInfoMap);

          if (context.mounted) {
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) => const BottomNav()));
          }
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Login Failed: ${e.toString()}")),
        );
      }
    }
  }

  Future signOut() async {
    await FirebaseAuth.instance.signOut();
  }

  Future deleteUser() async {
    User? user = FirebaseAuth.instance.currentUser;
    user?.delete();
  }
}
