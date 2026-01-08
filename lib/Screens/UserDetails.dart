import 'package:ecommerce/Screens/Readdetails.dart';
import 'package:ecommerce/Service/UserDetailsdatabase.dart';
import 'package:flutter/material.dart';

class Userdetails extends StatefulWidget {
  const Userdetails({super.key});

  @override
  State<Userdetails> createState() => _UserdetailsState();
}
TextEditingController nameController = new TextEditingController();
TextEditingController AgeController = new TextEditingController();
TextEditingController EmailController = new TextEditingController();
TextEditingController ProfileController = new TextEditingController();
TextEditingController AdressController = new TextEditingController();


class _UserdetailsState extends State<Userdetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 50,left: 20,right: 20),
        child: Column(
          
          children: [
            Text("User Details",style: TextStyle(fontSize: 25,color: Colors.orange,fontWeight: FontWeight.bold),),
            TextFormField(
              controller:nameController ,
              decoration: InputDecoration(
                    label: Text("Name"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)
                    )
        
                  ),
            ),
            SizedBox(
              height: 20,
            ),
            TextFormField(
              controller: AgeController,
              decoration: InputDecoration(
                label: Text("Age"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
            ),
            SizedBox(
              height: 20,
            ),

            TextFormField(
              controller: EmailController,
              decoration: InputDecoration(
                    label: Text("Email"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)
                    )
        
                  ),
            ),
            SizedBox(
              height: 20,
            ),
            TextFormField(
              controller: ProfileController,
              decoration: InputDecoration(

                label: Text("Profile image"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
            ),
            SizedBox(
              height: 20,
            ),
            TextFormField(
              controller: AdressController,
              decoration: InputDecoration(
                label: Text("Adress"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
            ),
            ElevatedButton(onPressed: (){
              Userdetailsdatabase().Create(nameController.text, AgeController.text, EmailController.text, ProfileController.text, AdressController.text);
              
            }, child: Text("Submit"))
        
          ],
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Readdata(AdressController: AdressController, AgeController: AgeController, EmailController: EmailController, ProfileController: ProfileController, nameController: nameController)));
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(16)
          ),
          child: Icon(Icons.add))),
    );
  }
}