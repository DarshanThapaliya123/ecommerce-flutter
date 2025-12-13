
import 'package:ecommerce/Widgets/Custom_Textfield.dart';
import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.white70 ,// slightly off-white
      body: Column(
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 16, 94, 19),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Icon(Icons.close, size: 30, color: Colors.white),
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 150),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_bag, color: Colors.white, size: 50),
                        Text(
                          "Zilly",
                          style: TextStyle(fontSize: 30, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 40),
                      child: CircleAvatar(
                        backgroundImage: NetworkImage(
                          "https://plus.unsplash.com/premium_photo-1689530775582-83b8abdb5020?w=1000&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cmFuZG9tJTIwcGVyc29ufGVufDB8fDB8fHww",
                        ),
                        radius: 40,
                      ),
                    ),
                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Albert Flores",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        Text(
                          "example@gmail.com",
                          style: TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                  ],
                ),

                Tfield(icon: Icon(Icons.person), txt: "Profile"),
                SizedBox(height: 10),
                Tfield(icon: Icon(Icons.article), txt: "My Order"),
                SizedBox(height: 10),
                Tfield(icon: Icon(Icons.message), txt: "Language"),
                SizedBox(height: 10),
                Tfield(icon: Icon(Icons.shield), txt: "Privacy Policy"),
                SizedBox(height: 10),
                Tfield(icon: Icon(Icons.info), txt: "About Us"),
                SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.only(left: 100,right: 100),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: const Color.fromARGB(255, 16, 94, 19)
                    ),
                    child: Center(
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: Icon(Icons.arrow_right_alt_rounded,color: Colors.white,size: 30,),
                          ),
                          TextButton(onPressed: (){}, child: Text("Logout",style: TextStyle(fontSize: 15,color: Colors.white),))
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
