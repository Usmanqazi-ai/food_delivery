import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:food_delivery/commen/firebase_toast_msg.dart';
import 'package:food_delivery/features/authentication/model/user_model.dart';
import 'package:food_delivery/features/home/screens/home_screen.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class SocialButtonController extends GetxController {
  final db = FirebaseFirestore.instance;
  Future<UserCredential?> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    // Obtain the auth details from the request
    final GoogleSignInAuthentication? googleAuth =
        await googleUser?.authentication;

    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );

    // Once signed in, return the UserCredential

    final UserCredential userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);

    await saveUserRecord(userCredential);
    Get.offAll(() => HomeScreen());
    return await FirebaseAuth.instance
        .signInWithCredential(credential)
        .then((onValue) {
      Get.offAll(() => HomeScreen());
    }).onError((error, stackTrace) {
      FirebaseToast().showToastMsg(error.toString());
    });
  }

  Future<void> saveUserRecord(UserCredential? userCredential) async {
    try {
      if (userCredential != null) {
        final user = UserModel(
            name: userCredential.user!.displayName ?? "",
            email: userCredential.user!.email ?? "",
            password: userCredential.user!.phoneNumber ?? "",
            deviceToken: '');
        await saveUserdata(user);
      }
    } catch (e) {
      throw "Data not saved ($e)";
    }
  }

  Future<void> saveUserdata(UserModel user) async {
    try {
      await db.collection("user").doc(user.id).set(user.toJason());
    } catch (e) {
      throw "Some Thing Went Wrong";
    }
  }
}
