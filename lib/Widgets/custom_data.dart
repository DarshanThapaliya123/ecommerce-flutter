import 'package:ecommerce/Admin/Update%20Product.dart';
import 'package:ecommerce/Screens/Productdetails.dart';
import 'package:flutter/material.dart';

class CustomData extends StatelessWidget {
  const CustomData({
    required this.testss,
    required this.imgsrc,
    required this.texts,
    super.key,
  });

  final String imgsrc;
  final String texts;
  final String testss;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min, // 🔑
      children: [
        AspectRatio(
          aspectRatio: 2, // square image for grid
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imgsrc,
              height: 150,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Center(
            child: Text(
              texts,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 2),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Center(
            child: Text(
              testss,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        
        
        
      ],
    );
  }
}
