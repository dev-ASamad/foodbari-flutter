import 'package:flutter/material.dart';
import 'package:foodbari/screens/login.dart';
import 'package:foodbari/screens/update_password.dart';
import 'package:foodbari/widgets/input_field.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {

  final con=TextEditingController();
  final otpCon=TextEditingController();

  final formKey = GlobalKey<FormState>();
  final otpFormKey = GlobalKey<FormState>();


  String? validateForgetPassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Username or email is required";
    }

    return null;
  }

  String? validateVerificationCode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Verification code is required";
    }

    if (value.length != 4) {
      return "Code must be 4 digits";
    }

    if (int.tryParse(value) == null) {
      return "Enter only numbers";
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

                Text("Forget Password",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                SizedBox(height: 16,),

                InputField(name: "Username or Email", hint: "", con: con, vali: validateForgetPassword,),

                SizedBox(height: 25,),
                GestureDetector(
                  onTap: (){
                    if(formKey.currentState!.validate()){
                      showDialog(context: context, builder: (context){
                        return StatefulBuilder(
                          builder: (context,DialogSetState){
                            return AlertDialog(
                              backgroundColor: Colors.white,
                              content: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(45),
                                    gradient: LinearGradient(colors: [
                                      Color(0xFFFFB3B3),Colors.white
                                    ],begin: Alignment.bottomCenter,end: Alignment.center)
                                ),
                                child: Form(
                                  key: otpFormKey,
                                  child: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                    
                                    
                                        Center(
                                          child: Container(
                                            padding: EdgeInsets.all(15),
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(215),
                                                color: Color(0xFFFFB3B3)
                                            ),
                                    
                                            child: Icon(Icons.contact_mail_rounded,color: Colors.redAccent,size: width*0.2,),
                                    
                                          ),
                                        ),
                                    
                                        SizedBox(height: 20,),
                                        Center(child: Text("Verification Code",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 40),)),
                                        SizedBox(height: 12,),
                                    
                                        Transform.translate(
                                          offset: Offset(0, height*0.07),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                    
                                              Container(
                                                decoration: BoxDecoration(
                                                    color: Color(0xFFFFB3B3),
                                                    border: BoxBorder.all(
                                                      color: Colors.grey,
                                                      width: 0.3,
                                                    ),
                                                    borderRadius: BorderRadius.circular(5)
                                                ),
                                                height: width*0.12,
                                                width: width*0.12,
                                                child: Center(child: Text("${otpCon.text.trim()!="" ? otpCon.text[0] : ""}",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),),
                                              ),
                                    
                                              Container(
                                                decoration: BoxDecoration(
                                                    color: Color(0xFFFFB3B3),
                                                    border: BoxBorder.all(
                                                      color: Colors.grey,
                                                      width: 0.3,
                                                    ),
                                                    borderRadius: BorderRadius.circular(5)
                                                ),
                                                height: width*0.12,
                                                width: width*0.12,
                                                child: Center(child: Text("${otpCon.text.trim().length>=2 ? otpCon.text[1] : ""}",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),),
                                              ),
                                    
                                              Container(
                                                decoration: BoxDecoration(
                                                    color: Color(0xFFFFB3B3),
                                                    border: BoxBorder.all(
                                                      color: Colors.grey,
                                                      width: 0.3,
                                                    ),
                                                    borderRadius: BorderRadius.circular(5)
                                                ),
                                                height: width*0.12,
                                                width: width*0.12,
                                                child: Center(child: Text("${otpCon.text.trim().length>=3 ? otpCon.text[2] : ""}",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),),
                                              ),
                                    
                                              Container(
                                                decoration: BoxDecoration(
                                                    color: Color(0xFFFFB3B3),
                                                    border: BoxBorder.all(
                                                      color: Colors.grey,
                                                      width: 0.3,
                                                    ),
                                                    borderRadius: BorderRadius.circular(5)
                                                ),
                                                height: width*0.12,
                                                width: width*0.12,
                                                child: Center(child: Text("${otpCon.text.trim().length>=4 ? otpCon.text[3] : ""}",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),),
                                              )
                                    
                                            ],
                                          ),
                                        ),
                                    
                                        TextFormField(
                                          validator: validateVerificationCode,
                                          controller: otpCon,
                                          keyboardType: TextInputType.number,
                                          maxLength: 4,
                                          style: TextStyle(
                                            color: Colors.transparent
                                          ),
                                          decoration: InputDecoration(
                                              border: InputBorder.none,
                                          ),
                                          cursorColor: Colors.transparent,
                                          onChanged: (val){
                                            DialogSetState(() {
                                            });
                                          },
                                        ),
                                    
                                        SizedBox(height: 16,),
                                        GestureDetector(
                                          onTap: (){
                                    
                                            if (validateVerificationCode(otpCon.text) == null) {
                                              Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) => UpdatePassword(),
                                                ),
                                              );
                                            }                },
                                          child: Flexible(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(5),
                                                color: Colors.red,
                                              ),
                                              height: 40,
                                              child: Center(
                                                child: Text("Continue",style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 20
                                                ),),),),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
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
                  child: Text("Send Code",style: TextStyle(
                  color: Colors.white,
                  fontSize: 20
                  ),),),),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
