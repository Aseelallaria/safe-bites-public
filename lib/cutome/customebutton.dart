import 'package:flutter/material.dart';

class Customebutton extends StatelessWidget{
  final void  Function()? onPressed;
  final String title;
  const Customebutton({super.key, this.onPressed, required this.title});
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 55,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Color.fromARGB(255, 255, 198, 202),
      onPressed: onPressed,
      child: Text(title,style: TextStyle(fontSize:15 , fontWeight:FontWeight.bold ), ),
    );
  }

}