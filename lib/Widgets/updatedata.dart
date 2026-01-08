import 'package:ecommerce/Service/UserDetailsdatabase.dart';
import 'package:flutter/material.dart';

class Update extends StatelessWidget {
   Update({super.key,required this.id,required this.AdressController,required this.AgeController,required this.EmailController,required this.ProfileController,required this.nameController});
  TextEditingController nameController;
  TextEditingController AgeController;
  TextEditingController EmailController;
  TextEditingController ProfileController;
  TextEditingController AdressController;
  String id;

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){

      showDialog(context: context, builder: (context){
       return AlertDialog(
        content: Column(
          
          children: [
            Text("Update",style: TextStyle(fontSize: 25,color: Colors.orange,fontWeight: FontWeight.bold),),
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
               Userdetailsdatabase().Update(id, nameController.text, AgeController.text, EmailController.text, ProfileController.text, AdressController.text);
               Navigator.pop(context);
               nameController.clear();
               AgeController.clear();
               EmailController.clear();
               ProfileController.clear();
               AdressController.clear();

              
            }, child: Text("Update"))
        
          ],
        ),
       );
      });
    }, icon: Icon(Icons.edit));
  }
}