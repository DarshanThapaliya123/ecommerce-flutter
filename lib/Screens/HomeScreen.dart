import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors:[
                Colors.purple,
                Colors.red
              ],
              begin: AlignmentGeometry.topLeft,
              end: AlignmentGeometry.bottomRight
              ),
              borderRadius: BorderRadius.circular(16)
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Welcome Back,Admin",style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold
                    
                    ),),
                    SizedBox(
                      height: 8,
                    ),
                    Text("Here's a overview of ur store",style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold
                    
                    ),)
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.all(10),
                  child: Icon(Icons.auto_graph_rounded,size: 30,),
                )
              ],
            ),
          ),
          GridView.count(crossAxisCount: 2,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          childAspectRatio: 1.4,
          children: [
            _buildStatCard(context,
            title:'Total orders',
            value:'Rs 500000',
            icon:Icons.shopping_cart_rounded,
            color:Colors.purple
            ),
             _buildStatCard(context,
            title:'Total orders',
            value:'Rs 50000',
            icon:Icons.shop, 
            color:Colors.green
            ),
             _buildStatCard(context,
            title:'Total Products',
            value:'Rs 5000',
            icon:Icons.shopping_cart_rounded,
            color:Colors.white
            ),
             _buildStatCard(context,
            title:'Total Customers',
            value:'350',
            icon:Icons.group,
            color:Colors.red
            ),
          ],
          ),
         Card(
  elevation: 0,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  ),
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Revenue overview",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                "Monthly view",
                style: GoogleFonts.poppins(color: Colors.amber),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 250,
          child: LineChart(
            LineChartData(
              lineBarsData: [
                LineChartBarData(
                  spots: const [
                    FlSpot(0, 3),
                    FlSpot(2.6, 2),
                    FlSpot(4.9, 5),
                    FlSpot(6.8, 3),
                    FlSpot(3.8, 1),
                    FlSpot(5.8, 2),
                    FlSpot(6.8, 3),
                  ],
                  isCurved: true,
                  gradient: const LinearGradient(
                    colors: [
                      Colors.cyanAccent,
                      Colors.blueAccent,
                    ],
                  ),
                  barWidth: 4,
                  dotData: FlDotData(show: false), // no dots
                ),
              ],
              gridData: FlGridData(show: true),   // optional grid lines
              titlesData: FlTitlesData(show: true), // optional axes titles
              borderData: FlBorderData(show: false), // remove border if you like
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Container(
          height: 300,
          width: double.infinity,
          decoration: BoxDecoration(
  color: Colors.transparent,
  borderRadius: BorderRadius.circular(16),
  border: Border.all(
    color: Colors.black,
    width: 0.5,
  ),
),
child: Align
(alignment: Alignment.topLeft,
  child: Padding(
    padding: const EdgeInsets.all(8.0),
    child: Text("Orders",style: GoogleFonts.poppins(fontSize: 16,color: Colors.purple,fontWeight: FontWeight.bold),),
  )),

        )
      ],
    ),
  ),
)

        ],
      ), 
    );
  }
  Widget _buildStatCard(
    BuildContext context,{
      required String title,
      required String value,
      required IconData icon,
      required Color color,
    }
  )
  {
    return Card(
      elevation:0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(16)
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient:   LinearGradient(colors: [
            Colors.red,
            Colors.blue,
          ],
          
          begin: Alignment.topLeft,
          end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(15)
        ),
        child: Stack(
          children: [
            Positioned(right: -20,
            top: -20,
            child: Opacity(opacity: 0.3,child: Icon(icon,size: 80,color: Colors.white,),),

            ),Padding(padding: EdgeInsetsGeometry.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon,color: Colors.white,size: 30,),
                SizedBox(
                  height: 10,
                ),
                Text(title,style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontSize: 14
                ),),
                Text(value,style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontSize: 14
                ),),

              ],
            ),
            )
          ],
        ),
      ),
    );
  }
}