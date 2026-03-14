import 'package:flutter/material.dart';

class Customelogo extends StatelessWidget{
  const Customelogo({super.key});
  @override

  Widget build(BuildContext context) {
    return     Center(
      child:   Container(
          alignment: Alignment.center,
          width: 100,
          height: 100,
          padding: EdgeInsets.all(10),
          child:  Image.asset("images/logo.png",width: 100 , height: 100,
          )),
    );
  }
}