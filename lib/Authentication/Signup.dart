import 'package:ecommerce/Authentication/Signin.dart';
import 'package:ecommerce/Service/Loginsignupfirebase.dart';
import 'package:ecommerce/Widgets/Custom_Scafold.dart';
import 'package:flutter/material.dart';
class SignupScreen extends StatefulWidget {
 SignupScreen({super.key});


@override
State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
final _formSignUpKey = GlobalKey<FormState>();
bool acceptTerms = false;
TextEditingController Name =  TextEditingController();
TextEditingController email = TextEditingController();
TextEditingController Password = TextEditingController();
 

@override
Widget build(BuildContext context) {
return CustomScafold(
child: SingleChildScrollView(
padding: EdgeInsets.only(
left: 25,
right: 25,
top: 30,
bottom: MediaQuery.of(context).viewInsets.bottom + 20,
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Center(
child: Text(
"Create Account",
style: TextStyle(
fontSize: 30,
fontWeight: FontWeight.w900,
color: Colors.black87,
),
),
),
SizedBox(height: 30),
Form(
key: _formSignUpKey,
child: Column(
children: [
TextFormField(
  controller: Name,
validator: (value) {
if (value == null || value.isEmpty) {
return 'Please enter your full name';
}
return null;
},
decoration: InputDecoration(
labelText: 'Full Name',
hintText: 'Enter your full name',
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(10),
),
),
),
SizedBox(height: 20),
TextFormField(
  controller:email,
  
validator: (value) {
if (value == null || value.isEmpty) {
return 'Please enter your email';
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
return 'Please enter a password';
} else if (value.length < 6) {
return 'Password must be at least 6 characters';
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
SizedBox(height: 20),
TextFormField(
  controller: Password,
obscureText: true,
validator: (value) {
if (value == null || value.isEmpty) {
return 'Please confirm your password';
}
return null;
},
decoration: InputDecoration(
labelText: 'Confirm Password',
hintText: 'Re-enter your password',
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(10),
),
),
),
SizedBox(height: 15),
Row(
children: [
Checkbox(
value: acceptTerms,
onChanged: (value) {
setState(() {
acceptTerms = value!;
});
},
),
Expanded(
child: Text(
"I accept the Terms and Conditions",
style: TextStyle(fontSize: 14),
),
),
],
),
SizedBox(height: 20),
SizedBox(
width: double.infinity,
height: 50,
child: ElevatedButton(
onPressed: () {
if (_formSignUpKey.currentState!.validate()) {
  Signup(email.text, Password.text);
if (!acceptTerms) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(
"You must accept the Terms and Conditions"),
),
);
return;
}
// TODO: Signup logic
}
},
style: ElevatedButton.styleFrom(
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(15),
),
),
child: Text(
"Sign Up",
style: TextStyle(fontSize: 18),
),
),
),
SizedBox(height: 20),
Center(
child: TextButton(
onPressed: () {
Navigator.push(context, MaterialPageRoute(builder: (e)=>SigninScreen()));
},
child: Text(
"Already have an account? Sign In",
style: TextStyle(color: Colors.black54),
),
),
),
],
),
),
],
),
),
);
}
}
