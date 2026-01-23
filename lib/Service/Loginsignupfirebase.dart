import 'package:firebase_auth/firebase_auth.dart';

void Signup(String Email,String Password) async{
  final FirebaseAuth auth =FirebaseAuth.instance;
  try{
   await auth.createUserWithEmailAndPassword(email: Email, password: Password);

  }
  on FirebaseAuthException catch(Error){

   print("invalid");
  }
}

void Signin(String Email,String Password) async{
  final FirebaseAuth auth =FirebaseAuth.instance;
  try{
   await auth.signInWithEmailAndPassword(email: Email, password: Password);

  }
  on FirebaseAuthException catch(Error){

   print("invalid");
  }
}