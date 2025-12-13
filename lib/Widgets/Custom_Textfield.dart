import 'package:flutter/material.dart';

class Tfield extends StatelessWidget {
  const Tfield({ required this.icon, required this.txt,  this.clr, super.key});
  final Color?clr;
  final String txt;
  final Widget icon;


  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 0.3,
        color: Colors.grey
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(leading: icon,iconColor: Colors.green, title: Text(txt), trailing: Icon(Icons.arrow_back_ios_new_rounded)),
    );
  }
}
