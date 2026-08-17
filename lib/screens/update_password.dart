import 'package:flutter/material.dart';
import 'package:foodbari/screens/login.dart';
import 'package:foodbari/widgets/input_field.dart';

class UpdatePassword extends StatefulWidget {
  const UpdatePassword({super.key});

  @override
  State<UpdatePassword> createState() => _UpdatePasswordState();
}

class _UpdatePasswordState extends State<UpdatePassword> {
  final con1=TextEditingController();
  final con2=TextEditingController();
  final con3=TextEditingController();

  final formKey = GlobalKey<FormState>();

  String? validateOldPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Old password is required";
    }

    return null;
  }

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

    if (value != con2.text) {
      return "Passwords do not match";
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final height=MediaQuery.sizeOf(context).height;
    final width=MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white,),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            Color(0xFFFFB3B3),
            Colors.white,
          ],begin: Alignment.bottomCenter,end: Alignment.center
          ),),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      padding: EdgeInsets.all(40),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(45),
                          color: Color(0xFFFFB3B3)
                      ),
              
                      child: Icon(Icons.lock_clock_rounded,color: Colors.redAccent,size: 40,),
              
                    ),
                  ),
              
                  SizedBox(height: 25,),
              
                  Text("Update Password",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                  SizedBox(height: 16,),
              
                  InputField(name: "Old Password", hint: "", con: con1, vali: validateOldPassword,),
              
                  SizedBox(height: 16,),
              
                  InputField(name: "New Password", hint: "", con: con2,vali: validateNewPassword,),
              
                  SizedBox(height: 16,),
              
                  InputField(name: "Confirm Password", hint: "", con: con3,vali: validateConfirmPassword,),
              
                  SizedBox(height: 25,),
                  GestureDetector(
                    onTap: (){
                      if(formKey.currentState!.validate()){
                        showDialog(context: context, builder: (context){
                          return AlertDialog(
                            backgroundColor: Colors.white,
                            content: Container(
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage("assets/images/backgrounds/celebration.jpg",),fit: BoxFit.cover),
                              ),
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [

                                    Text("Password Updated",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                                    SizedBox(height: 16,),

                                    Center(
                                      child: Container(
                                        padding: EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(215),
                                            color: Color(0xFFFFB3B3)
                                        ),

                                        child: Icon(Icons.done,color: Colors.green,size: width*0.5,),

                                      ),
                                    ),

                                    SizedBox(height: 20,),
                                    Center(child: Text("Thank You",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 40),)),
                                    SizedBox(height: 12,),

                                    Center(child: Text("Your Password has been Updated",style: TextStyle(color:Colors.green, fontWeight: FontWeight.bold,fontSize: 15),)),

                                    SizedBox(height: 16,),
                                    GestureDetector(
                                      onTap: (){
                                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: Colors.red,
                                        ),
                                        height: 40,
                                        width: width*0.97,
                                        child: Center(
                                          child: Text("Back to Login",style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 20
                                          ),),),),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        });
                      }
                    },
                    child: Container(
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
                        ),),),),
                  ),
              
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
