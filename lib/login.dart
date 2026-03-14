import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'cutome/customebutton.dart';
import 'cutome/customelogo.dart';
import 'cutome/textformfield.dart';
import 'homescreen.dart';

class Login extends StatefulWidget{
  const Login({super.key});
  @override
  State<Login> createState()=> _loginState();
}
class _loginState extends State<Login> {
  TextEditingController Email =TextEditingController();
  TextEditingController password =TextEditingController();
  Customebutton button =Customebutton(title:"" );
  String message="";
  Future<void> signIn() async {
    try {
      final userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
          email: Email.text.trim(),
          password: password.text.trim());
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const Homescreen()),
      );
    } catch (e) {
      setState(() {
        message='failed to login $e';
      });
    }
  }
  Future<void> resetPassword() async {
    try {
      await FirebaseAuth.instance
          .sendPasswordResetEmail(email: Email.text.trim());
      setState(() {
        message='check your email';
      });

    } catch (e) {
      setState(() {
        message='failed to reset password $e';
      });
    }
  }


  @override
  Widget build (BuildContext  context){
    return Scaffold(
      body: Container(
        padding:EdgeInsets.all(20) ,
        color: Color.fromARGB(255, 254, 254, 254),
        child: ListView( children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(height: 50),
              Customelogo(),
              Container(height: 10),
              Center( child:
              Text("Log in",style: TextStyle(fontSize: 33, fontWeight: FontWeight.w700,fontFamily: 'Pacifico',),textAlign:TextAlign.center,),
              ),
              Container(height: 25),
              Text("Email" ,style: TextStyle(fontSize: 19,)),
              customTextForm(hinttext: "Enter your e-mail", mycontroller: Email,prefixIcon: Icons.email ),
              Container(height: 20),
              Text("Password",style: TextStyle(fontSize: 19,),),
              customTextForm(hinttext: "Enter your password", mycontroller: password, prefixIcon: Icons.lock, isPassword: true,),
              Container(height: 10),
              Container(
                  alignment: Alignment.topRight ,
                  child: TextButton (
                    onPressed: (){resetPassword();},child: Text("forget password?",style: TextStyle(color:Color.fromARGB(255, 79, 79, 79)),),
                  )
              ),
              Container(
                  alignment: Alignment.center,
                  child: Customebutton(title : "Log in", onPressed:(){signIn();
                    //Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=> Homescreen(),));
                  })
              ),
              Container(height: 10),
              Container(
                alignment:Alignment.bottomCenter,
                child: TextButton(onPressed:  (){Navigator.of(context).pushNamed("signup");},
                  child: Text("or Sign up here",style: TextStyle(color:Color.fromARGB(255, 79, 79, 79)),
                  ),
                ),
              ),
              Text(message),
            ],)
        ]),
      ),
    );
  }
}