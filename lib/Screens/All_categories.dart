import 'package:ecommerce/Widgets/All.dart';
import 'package:flutter/material.dart';

class AllCategories extends StatelessWidget {
  const AllCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios, color: Colors.white, size: 15),
        title: Text("All Categories", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 5, 81, 7),
        toolbarHeight: 40,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                all(
                  net:
                      "https://www.freepik.com/free-photo/colorful-fruits-tasty-fresh-ripe-juicy-white-desk_7916413.htm#fromView=keyword&page=1&position=0&uuid=5370ce45-02b5-43ba-bd85-51a056ea025e&query=Fresh+fruit",
               test:"Fresh Fruits" , ),
               SizedBox(
                width: 20,
               ),
               all(test: "Vegetable", net:"https://cdn.mos.cms.futurecdn.net/v2/t:0,l:200,cw:1200,ch:1200,q:80,w:1200/ttRcAKkAuabG9JWzvahtiA.jpg" ),
                SizedBox(
                width: 20,
               ),
               all(test:"Juice" , net: "https://www.alphafoodie.com/wp-content/uploads/2020/11/Orange-Juice-1-of-1.jpeg"),
                SizedBox(
                width: 30,
               ),
               all(test: "Toys", net:"https://i.ytimg.com/vi/89uATInB8eI/maxresdefault.jpg" ),
                SizedBox(
                width: 20,
               ),
              ],
            ),
          ),
          SizedBox( height: 20,),
          Padding(
            padding: const EdgeInsets.only(left: 30),
            child: Row(
              children: [
                all(test: "Fish", net: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8L2-VDymLiei90xuO7w4INXoCj928ZuLaNYMp_Pf-ORPShS7vvZO0HVcG8y7NA7gxD0VA0IvZ3cjrS4J6x5o2lb8_GwYLTpRwvF_cAD58&s=10"),
                 SizedBox(
                width: 20,
               ),
                all(test: "Desserts", net: "https://cdn.prod.website-files.com/614a379840dbad1848e598c2/679906d29abceb2bbceb06b3_6799062816366d61273c52b4_IMG_1560.jpeg"),
                 SizedBox(
                width: 20,
               ),
                all(test: "Pets Food", net: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNv6HRu9bERmoyo6Xz17FTE7lIChLKopSOXg&s"),
                 SizedBox(
                width: 20,
               ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
