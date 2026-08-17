import 'package:flutter/material.dart';
import 'package:foodbari/screens/sign_up.dart';
import 'package:foodbari/widgets/input_field.dart';

import '../theme/app_constants.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'forget_password.dart';
import 'home.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final eCon=TextEditingController();
  final pCon=TextEditingController();
  final _fKey=GlobalKey<FormState>();

  bool value=true,nValue=false;

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }

    if (!value.contains("@") || !value.contains(".")) {
      return "Enter a valid email";
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }

    if (value.length < 6) {
      return "Password must be at least 6 characters";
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
          
                Text("Create Account", style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TextButton(onPressed: (){
                    }, child: Text("Sign In",style: TextStyle(color: Colors.black),)),
          
                    SizedBox(width: 8,),
          
                    TextButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SignUp()));
                    }, child: Text("Sign Up",style: TextStyle(color: Colors.grey),)),
                  ],
                ),
          
                Form(
                  key: _fKey,
                  child: Column(
                    children: [
                      
                      InputField(name: "Username or Email", hint: "e.g: AbdulSamad@gmail.com", con: eCon, vali: validateEmail,),
          
                      SizedBox(height: 10,),
          
                      InputField(name: "Password", hint: "e.g; A@0283", con: pCon, hide: true,vali: validatePassword,),
                    ],
                  ),
                ),
          
                Row(
                  children: [
                    Checkbox(value: value, onChanged:(nValue){ setState(() {
                      value = nValue!;
                    });},checkColor: Colors.white,fillColor:WidgetStateProperty.all(Colors.red),),
          
                    Expanded(child: Text("I consent to the privacy policy",style: TextStyle(color: Colors.grey),)),
          
                    TextButton(onPressed: (){
                      Navigator.push(context,MaterialPageRoute(builder: (context)=>ForgetPassword()));
                    }, child: Text("Forgot Password",style: TextStyle(color: Colors.red,))),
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
                      child: Text("Sign In",style: TextStyle(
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
                    child: Center(child: FaIcon(FontAwesomeIcons.google,color: Colors.redAccent,)),
                  ),
          
                SizedBox(width: 8,),
          
                Container(
                  height: 28,
                  width: 28,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(3)
                  ),
                  child: Center(child: Icon(Icons.facebook,color: Colors.blueAccent,)),
                ),
          
                      SizedBox(width: 8,),
          
                Container(
                  height: 28,
                  width: 28,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(3)
                  ),
                  child: Center(child: FaIcon(FontAwesomeIcons.linkedin,color: Colors.blueAccent,)),
                )
                ],),
          
                SizedBox(height: 8,),
          
                InkWell(
                  onTap: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Home()));
                  },
                  child: Center(
                    child: Text("Continue as Guest",style: TextStyle(
                      color: Colors.blueAccent,
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold

                    ),),
                  ),
                )
              ],
            ),
        ),
        ),

    );
  }
}
