import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase/screens/home.dart';
import 'package:firebase/screens/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';

class AuthServices {

final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  
  Future<void> register(String name, String email, String password) async {
    try {
    
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email, 
        password: password
      );
_db.collection('user').doc(userCredential.user!.uid).set({
  'id' : userCredential.user!.uid,
  'name' : name,
  'email ' : email,
  'isverfied' : false,
  'password' : password});
    
      Get.to(LoginField());
      await userCredential.user!.sendEmailVerification();

     
      await _db.collection("users").doc(userCredential.user!.uid).set({
        "name": name,
        "email": email,
        "uid": userCredential.user!.uid,
        "createdAt": DateTime.now(),
      });

      Get.snackbar("Success", "Verification email sent! Please check your inbox.");
      
    } on FirebaseAuthException catch (e) {
      // Firebase specific errors handle karein (e.g. email already in use)
      Get.snackbar("Error", e.message ?? "Authentication failed");
    } catch (e) {
      // Baki general errors
      Get.snackbar("Error", "Something went wrong. Try again.");
    }
  }
// login

login(String email, password) async{
UserCredential userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
if(userCredential.user!.emailVerified ==  false){
Get.snackbar("Notification", "Verfied your email firts");
}else{
  _db.collection('users').doc(userCredential.user!.uid).update(
    {
      'isverfied' : true
    }
  );
  Get.offAll(Home());
  Get.snackbar("Notification", "Logging as $email");
}
}

// logout
}
