import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'cutome/customebutton.dart';
import 'cutome/customelogo.dart';
import 'cutome/textformfield.dart';
import 'homescreen.dart';

class Signup extends StatefulWidget{
const Signup({super.key});
@override
State<Signup> createState()=> _Signupstate();
}
class _Signupstate extends State<Signup> {
//TextEditingController name =TextEditingController();
TextEditingController Email =TextEditingController();
TextEditingController password =TextEditingController();
Customebutton button =Customebutton(title:"" );
String message="";
Future<void> signUp() async {
  try {
    final userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
        email: Email.text.trim(),
        password: password.text.trim());

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const Homescreen()),
    );
  } catch (e) {
    setState(() {
      message='failed to signup $e';
    });
  }
}

@override
Widget build (BuildContext  context){
return Scaffold(
appBar: AppBar(),
body:Container (
padding:EdgeInsets.fromLTRB(20, 0, 20, 0) ,
color: Color.fromARGB(255, 254, 254, 254),
child: ListView( children: [
Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Container(height: 50),
Customelogo(),
Container(height: 10),
Center(child:
Text("Signup",style: TextStyle(fontSize: 33, fontWeight: FontWeight.bold,fontFamily:'Pacifico' ),textAlign: TextAlign.center,),
),

Container(height: 25),
Text("Email" ,style: TextStyle(fontSize: 19,)),
customTextForm(hinttext: "Enter your e-mail", mycontroller: Email,prefixIcon: Icons.email),
Container(height: 25),
Text("Password",style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold),),
  customTextForm(hinttext: "Enter your password", mycontroller: password, prefixIcon: Icons.lock, isPassword: true,),
Container(height: 10),

Container(height: 10),
Container(
alignment: Alignment.center,
child: Customebutton(title : "Sign up", onPressed:(){signUp(); })
  //Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=> Homescreen(),));})
),
Container(height: 10),
  Text(message)
] ),
] ),
));
}
}