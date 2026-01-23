
import 'package:ecommerce/Screens/HomeScreen.dart';
import 'package:ecommerce/Service/Loginsignupfirebase.dart';
import 'package:ecommerce/Widgets/Custom_Scafold.dart';
import 'package:flutter/material.dart';
class SigninScreen extends StatefulWidget {
const SigninScreen({super.key});

@override
State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
final _formSignInKey = GlobalKey<FormState>();
bool rememberPassword = false;
TextEditingController Name =  TextEditingController();
TextEditingController email = TextEditingController();
TextEditingController Password = TextEditingController();

@override
Widget build(BuildContext context) {
return CustomScafold(
child: Column(
children: [
Expanded(
flex: 1,
child: SizedBox(),
),
Expanded(
flex: 8,
child: Container(
padding: EdgeInsets.symmetric(horizontal: 25, vertical: 30),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.only(
topLeft: Radius.circular(40),
topRight: Radius.circular(40),
),
),
child: Form(
key: _formSignInKey,
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Center(
child: Text(
"Welcome Back",
style: TextStyle(
fontSize: 30,
fontWeight: FontWeight.w900,
color: Colors.black87,
),
),
),
SizedBox(height: 30),
TextFormField(
  controller: email,
validator: (value) {
if (value == null || value.isEmpty) {
return 'Please enter Email';
}
return null;
},
decoration: InputDecoration(
labelText: 'Email',
hintText: 'Enter your email',
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(10),
),
),
),
SizedBox(height: 20),
TextFormField(
  controller: Password,
obscureText: true,
validator: (value) {
if (value == null || value.isEmpty) {
return 'Please enter Password';
}
return null;
},
decoration: InputDecoration(
labelText: 'Password',
hintText: 'Enter your password',
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(10),
),
),
),
SizedBox(height: 15),
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Row(
children: [
Checkbox(
value: rememberPassword,
onChanged: (value) {
setState(() {
rememberPassword = value!;
});
},
),
Text("Remember Me"),
],
),
TextButton(
onPressed: () {
// TODO: Forgot password action
},
child: Text("Forgot Password?"),
),
],
),
SizedBox(height: 20),
SizedBox(
width: double.infinity,
height: 50,
child: ElevatedButton(
  
onPressed: () {
  if(_formSignInKey.currentState!.validate()){
    Signin(email.text, Password.text);
  }
   Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => Homescreen()),
);
},
style: ElevatedButton.styleFrom(
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(15),
),
),
child: Text(
"Sign In",
style: TextStyle(fontSize: 18),
),
),
),
SizedBox(height: 20),
Center(
child: TextButton(
onPressed: () {
// TODO: Navigate to Sign Up screen
},
child: Text(
"Don't have an account? Sign Up",
style: TextStyle(color: Colors.black54),
),
),
),
],
),
),
),
),
],
),
);
}
}
