import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:food_delivery/commen/firebase_toast_msg.dart';
import 'package:food_delivery/features/authentication/model/user_model.dart';
import 'package:food_delivery/features/authentication/screens/sign_in_screens/sign_in_screen.dart';
import 'package:get/get.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();
  String? email = FirebaseAuth.instance.currentUser?.email;
  var currentUser = "no Value".obs;
  var emailCurrentUser = "".obs;
  var phoneNumCurrentUser = "".obs;
  var bioCurrentUser = "".obs;

  final db = FirebaseFirestore.instance;
  final auth = FirebaseAuth.instance;

  createUser(UserModel user) async {
    await db.collection("user").add(user.toJason()).then((onValue) {
      FirebaseToast().showToastMsg("Account Has been created");
    }).onError((error, stackTrace) {
      FirebaseToast().showToastMsg(error.toString());
    });
  }

  // Future<UserModel?> getUserDetails(String? userId) async {
  //   if (userId == null) {
  //     return currentUser.value = null;
  //   } else {
  //     final doc = await db.collection('user').doc(userId).get();
  //     return currentUser.value =
  //         UserModel.fromFirebase(doc.data() ?? {}, userId);
  //   }
  // }

  Future<void> getUserByEmail(String? email) async {
    try {
      final CollectionReference userCollection = db.collection('user');
      // Query the collection to find the document with the specific email
      QuerySnapshot querySnapshot =
          await userCollection.where('email', isEqualTo: email).get();
      if (querySnapshot.docs.isNotEmpty) {
        // Assuming there’s only one user with the given email
        DocumentSnapshot userDoc = querySnapshot.docs.first;
        // Accessing user data
        Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
        if (userData["phone"] != null) {
          updateUserName(userData["name"], userData["phone"], userData["bio"]);
          emailCurrentUser.value = userData["email"];
        } else {
          updateUserOnlyName(userData["name"]);
          emailCurrentUser.value = userData["email"];
        }

        print('User Data: $userData');
      } else {
        print('No user found with email: $email');
      }
    } catch (e) {
      print('Error retrieving user: $e');
    }
  }

  Future<void> reAuthenticateAndDelete(String email, String password) async {
    try {
      final User? user = await auth.currentUser;
      AuthCredential credential =
          EmailAuthProvider.credential(email: email, password: password);

      await user?.reauthenticateWithCredential(credential).then((onValue) {
        onValue.user?.delete().then((onValue) {
          FirebaseToast().showToastMsg("Account Deleted");
          Get.offAll(SignInScreen());
        });
      }).onError((FirebaseAuthException error, stackTrace) {
        switch (error.code) {
          case ("invalid-email"):
            FirebaseToast().showToastMsg("Email address is invalid.");
            break;
          case ("wrong-password"):
            FirebaseToast().showToastMsg("Wrong email/password combination.");
            break;
          case ("invalid-credential"):
            FirebaseToast().showToastMsg(" Please input valid credential");
            break;
          case ("user-not-found"):
            FirebaseToast().showToastMsg("No user found with this email.");
            break;
          case ("user-disabled"):
            FirebaseToast().showToastMsg("User disabled.");
            break;
          default:
            FirebaseToast().showToastMsg("something went wrong");
        }
      });

      final CollectionReference userCollection = db.collection('user');
      QuerySnapshot querySnapshot =
          await userCollection.where('email', isEqualTo: email).get();
      if (querySnapshot.docs.isNotEmpty) {
        DocumentSnapshot userDoc = querySnapshot.docs.first;
        String docId = userDoc.id;
        await userCollection.doc(docId).delete();
      }
      print("Account deleted");
    } catch (e) {
      print("this is exception : $e");
      // Handle exceptions
    }
  }

  Future<void> updateUserDataByEmail(
    String? email,
    String updatedName,
    String updatedPhone,
    String updatedBio,
  ) async {
    try {
      final CollectionReference userCollection = db.collection('user');
      // Query the collection to find the document with the specific email
      QuerySnapshot querySnapshot =
          await userCollection.where('email', isEqualTo: email).get();
      if (querySnapshot.docs.isNotEmpty) {
        // Assuming there’s only one user with the given email
        DocumentSnapshot userDoc = querySnapshot.docs.first;

        String docId = userDoc.id;
        await userCollection.doc(docId).update(
            {'name': updatedName, 'phone': updatedPhone, 'bio': updatedBio});
        Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;

        print('User Data: $userData');
      } else {
        print('No user found with email: $email');
      }
    } catch (e) {
      print('Error retrieving user: $e');
    }
  }

  void updateUserName(String newName, String newPhone, String bio) {
    currentUser.value = newName;
    phoneNumCurrentUser.value = newPhone;
    bioCurrentUser.value = bio;
  }

  void updateUserOnlyName(String newName) {
    currentUser.value = newName;
  }

  @override
  void onInit() {
    super.onInit();
    // getUserDetails("email");
    updateUserName(
        currentUser.value, phoneNumCurrentUser.value, bioCurrentUser.value);
    getUserByEmail(email);
  }

// Future<UserModel?> getUserDetails(String userId) async {
//   try {
//     DocumentSnapshot<Map<String, dynamic>> document =
//         await db.collection('user').doc(userId).get();
//     if (document.exists && document.data() != null) {
//       return UserModel.firebaseSnapshot(document.data()!);
//     } else {
//       print('No such document!');
//       return null;
//     }
//   } catch (e) {
//     print('Error fetching user data: $e');
//     return null;
//   }
// }
}
