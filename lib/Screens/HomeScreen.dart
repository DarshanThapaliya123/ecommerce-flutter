import 'package:ecommerce/Screens/All_categories.dart';
import 'package:ecommerce/Screens/Profile.dart';
import 'package:ecommerce/Widgets/Categories_custom.dart';
import 'package:ecommerce/Widgets/custom_data.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 250,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: Colors.white,
            ),

            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder:(context)=>Profile()));
                        },
                        child: CircleAvatar(
                          backgroundColor: const Color(0xfec3e703),
                          radius: 25,
                          child: Icon(Icons.settings),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Text("Delivery address"),
                          ),
                          Text(
                            "92 High Street,London",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      CircleAvatar(
                        backgroundColor: const Color.fromARGB(
                          255,
                          224,
                          219,
                          219,
                        ),
                        radius: 25,
                        child: Icon(Icons.notifications),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: TextField(
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: "Search the entire shop",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFFA8D6DA),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            "Delivery is",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.white,
                          ),

                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 10,
                              right: 10,
                              top: 5,
                              bottom: 5,
                            ),
                            child: Text("50%"),
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "cheaper",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadiusDirectional.circular(16),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20, top: 20),
                        child: Text(
                          "Categories",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 20, right: 20),
                        child: Row(
                          children: [
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AllCategories(),
                                  ),
                                );
                              },
                              child: Text(
                                "See all",
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                            CircleAvatar(
                              radius: 10,
                              child: Icon(Icons.arrow_forward, size: 10),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 120,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        Categories(
                          imagepath: "assets/images/iphoness.png",
                          texts: "Phones",
                        ),
                        SizedBox(width: 20),
                        Categories(
                          imagepath: "assets/images/cameras.jpg",
                          texts: "Cameras",
                        ),
                        SizedBox(width: 20),
                        Categories(
                          imagepath: "assets/images/Consoles.png",
                          texts: "Console",
                        ),
                        SizedBox(width: 20),
                        Categories(
                          imagepath: "assets/images/laptops.jpg",
                          texts: "Laptop",
                        ),
                        SizedBox(width: 20),
                        Categories(
                          imagepath: "assets/images/headphones.jpg",
                          texts: "HeadPhone",
                        ),
                        SizedBox(width: 20),
                        Categories(
                          imagepath: "assets/images/iphoness.png",
                          texts: "Phones",
                        ),
                        SizedBox(width: 20),
                        Categories(
                          imagepath: "assets/images/iphoness.png",
                          texts: "Phones",
                        ),
                        SizedBox(width: 20),
                        Categories(
                          imagepath: "assets/images/iphoness.png",
                          texts: "Phones",
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Text(
                          "Flash Sale",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: const Color(0xfec3e703),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("02:59:23"),
                        ),
                      ),
                      SizedBox(width: 30),
                      Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: Row(
                          children: [
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                "See all",
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                            CircleAvatar(
                              radius: 10,
                              child: Icon(Icons.arrow_forward, size: 10),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 1,
                      mainAxisSpacing: 1,
                      childAspectRatio: 0.9,
                      children: [
                        CustomData(testss: "128GB Nature Titanium", imgsrc: "assets/images/iphoness.png", texts: "Apple IPhone 15 Pro"),
                        CustomData(testss: "True Wireless Black", imgsrc: "assets/images/hp.png", texts: "Samsung Galaxy Buds Pro"),
                        CustomData(testss: "128GB Nature Titanium", imgsrc: "assets/images/iphoness.png", texts: "Apple IPhone 15 Pro"),
                        CustomData(testss: "True Wireless Black", imgsrc: "assets/images/hp.png", texts: "Samsung Galaxy Buds Pro"),
                        CustomData(testss: "128GB Nature Titanium", imgsrc: "assets/images/iphoness.png", texts: "Apple IPhone 15 Pro"),
                        CustomData(testss: "True Wireless Black", imgsrc: "assets/images/hp.png", texts: "Samsung Galaxy Buds Pro")
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
