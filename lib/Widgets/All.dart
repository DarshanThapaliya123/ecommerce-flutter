import 'package:flutter/material.dart';

class all extends StatelessWidget {
  const all({ required this.test,required this.net,super.key});
  final String net;
  final String test;

  @override
  Widget build(BuildContext context) {
    return Column(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                      net
                    ),
                    
                  ),
                  Text(test)
                ],
              );
  }
}