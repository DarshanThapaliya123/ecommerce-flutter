import 'package:ecommerce/Screens/HomeScreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
   int _selectedIndex = 0;
  final List _screens=[
    const Homescreen(),
    const Center(
      child: Text("Order Management"),
    ),
    const Center(
      child: Text("Product Catalog"),
    ),
    const Center(
      child: Text("Cutomer Insights"),
    ),
    
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         title: Text("Dp Shop",style: GoogleFonts.poppins(fontWeight: FontWeight.bold,color: Colors.white),),
      actions: [
        IconButton(onPressed: (){}, icon: Icon(Icons.notifications,color:Colors.white)),
        CircleAvatar(
          radius: 20,
          
        )
      ],
      ),
      body:_screens[_selectedIndex],
    bottomNavigationBar: BottomNavigationBar(
      backgroundColor: Colors.black,
elevation: 10,

      currentIndex: _selectedIndex,
    onTap: (index){
      setState(() {
        _selectedIndex = index;
      });
    },
    items: [
      BottomNavigationBarItem(icon:Icon(Icons.dashboard),label: "Dashboard" ),
      BottomNavigationBarItem(icon:Icon(Icons.shopping_cart),label: "orders" ),
      BottomNavigationBarItem(icon:Icon(Icons.inventory),label: "products" ),
      BottomNavigationBarItem(icon:Icon(Icons.people),label: "Customers" ),
    ],
    ),
    );
  }
}

    
  
