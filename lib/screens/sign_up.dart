import 'package:flutter/material.dart';
import 'package:foodbari/widgets/input_field.dart';

import '../theme/app_constants.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'home.dart';
import 'login.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _LoginState();
}

class _LoginState extends State<SignUp> {

  final uNCon=TextEditingController();
  final eCon=TextEditingController();
  final pCon=TextEditingController();
  final _fKey=GlobalKey<FormState>();

  bool value=true,nValue=false;

  String? validateNewPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "New password is required";
    }

    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }

    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Confirm password is required";
    }

    if (value != pCon.text) {
      return "Passwords do not match";
    }

    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }

    if (!value.contains("@") || !value.contains(".")) {
      return "Enter a valid email";
    }

    return null;
  }

  String? validateUsername(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Username is required";
    }

    if (value.trim().length < 3) {
      return "Username must be at least 3 characters";
    }

    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Phone number is required";
    }

    if (value.trim().length < 10) {
      return "Enter a valid phone number";
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final height=MediaQuery.sizeOf(context).height;
    final width=MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            Color(0xFFFFB3B3),
            Colors.white,
          ],begin: Alignment.bottomCenter,end: Alignment.center
          ),),
        padding: EdgeInsets.all(10),
        height: height,
        width: width,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/logos/logo.png",height: height*0.10,width:width*0.10,color: Colors.red,),
                  Column(
                    children: [
                      Text("$appName",style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 20
                      ),),
          
                      Text("       -----Delivery Man",style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 10
                      ))
                    ],
                  ),
                ],
              ),
          
              SizedBox(height: height*0.20,),
          
              Text("Welcome back!", style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  TextButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
                  }, child: Text("Sign In",style: TextStyle(color: Colors.grey,))),
          
                  SizedBox(width: 8,),
          
                  TextButton(onPressed: (){
          
                  }, child: Text("Sign Up",style: TextStyle(color: Colors.black),)),
                ],
              ),
          
              Form(
                key: _fKey,
                child: Column(
                  children: [
          
                    InputField(name: "Username", hint: "e.g: AbdulSamad010", con: uNCon,vali: validateUsername,),
          
                    SizedBox(height: 10,),
          
                    InputField(name: "Email", hint: "e.g: AbdulSamad@gmail.com", con: eCon,vali: validateEmail,),
          
                    SizedBox(height: 10,),
          
                    InputField(name: "Password", hint: "e.g; A@0283", con: pCon, hide: true,vali: validateNewPassword,),
          
                    SizedBox(height: 10,),
          
                    InputField(name: "Password", hint: "Enter Password Again", con: pCon, hide: true,vali: validateConfirmPassword,),
                  ],
                ),
              ),
          
              Row(
                children: [
                  Checkbox(value: value, onChanged:(nValue){ setState(() {
                    value = nValue!;
                  });},checkColor: Colors.white,fillColor:WidgetStateProperty.all(Colors.red),),
          
                  Expanded(child: Text("Remember me",style: TextStyle(color: Colors.grey),)),
          
                  TextButton(onPressed: (){}, child: Text("Forgot Password",style: TextStyle(color: Colors.red,))),
                ],
              ),
          
              GestureDetector(
                onTap: (){
                  if(_fKey.currentState!.validate()) {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (context) => Home()));
                  }
                },
                child:Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: Colors.red,
                  ),
                  height: 40,
                  width: width*0.97,
                  child: Center(
                    child: Text("Sign Up",style: TextStyle(
                        color: Colors.white,
                        fontSize: 20
                    ),),),),),
          
              SizedBox(height: 8,),
          
              Center(child: Text("Sign In with Social")),
          
              SizedBox(height: 8,),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 28,
                    width: 28,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(3)
                    ),
                    child: Center(child: FaIcon(FontAwesomeIcons.google)),
                  ),
          
                  SizedBox(width: 8,),
          
                  Container(
                    height: 28,
                    width: 28,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(3)
                    ),
                    child: Center(child: Icon(Icons.facebook)),
                  ),
          
                  SizedBox(width: 8,),
          
                  Container(
                    height: 28,
                    width: 28,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(3)
                    ),
                    child: Center(child: FaIcon(FontAwesomeIcons.linkedin)),
                  )
                ],),
          
              SizedBox(height: 8,),
          
              Center(
                child: Text("Continue as Guest",style: TextStyle(
                    color: Colors.blueAccent,
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.bold
          
                ),),
              )
            ],
          ),
        ),
      ),

    );
  }
}
