import 'package:flutter/material.dart';
import 'package:foodbari/screens/profile.dart';
import 'package:foodbari/widgets/input_field.dart';



class ProfileEdit extends StatefulWidget {
  const ProfileEdit({super.key});

  @override
  State<ProfileEdit> createState() => _ProfileEditState();
}

class _ProfileEditState extends State<ProfileEdit> {

  final nameCon1=TextEditingController();
  final nameCon2=TextEditingController();
  final con2=TextEditingController();
  final con3=TextEditingController();
  final con4=TextEditingController();
  final con5=TextEditingController();

  final formKey=GlobalKey<FormState>();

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

    if (value != con3.text) {
      return "Passwords do not match";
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

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }

    if (!value.contains("@") || !value.contains(".")) {
      return "Enter a valid email";
    }

    return null;
  }

  String? validateFirstName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "First name is required";
    }

    if (value.trim().length < 2) {
      return "First name is too short";
    }

    return null;
  }

  String? validateLastName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Last name is required";
    }

    if (value.trim().length < 2) {
      return "Last name is too short";
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {

    final width=MediaQuery.sizeOf(context).width;

    final height=MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
            
                  Container(
                    padding: EdgeInsets.all(8),
                    height: height*0.1,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.only(bottomRight: Radius.circular(30))
                    ),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Row(
                        children: [
                          IconButton(onPressed: (){
                            Navigator.pop(context);
                          }, icon: Icon(Icons.arrow_back_ios,color: Colors.white,),
                          ),
            
                          Text("Profile Edit",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),),
            
                        ],
                      ),
                    ),),
            
                  Padding(padding: EdgeInsets.fromLTRB(8,30,8,8),
            
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
            
                        ClipRRect(
                          borderRadius: BorderRadius.circular(145),
                          child: Image.asset("assets/images/peoples/pic3.PNG",fit: BoxFit.cover,height:height*0.1,
                            width: width*0.14,),
                        ),
            
                        Transform.translate(
                          offset: Offset(width*0.055, -height*0.05),
                child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                                padding: EdgeInsets.all(4),
                                decoration:BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                              color: Colors.blue
                            ),child: Icon(Icons.edit,color: Colors.white,)),
                          ),
                        ),
            
                        Text("Abdul Samad",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
            
                        SizedBox(height: 16,),
            
                        Row(
                          children: [
            
                            Expanded(child: InputField(name: "First Name", hint: "Abdul", con: nameCon1,vali: validateFirstName,)),
            
                            SizedBox(width: width*0.01,),
            
                            Expanded(child: InputField(name: "Last Name", hint: "Samad", con: nameCon2,vali: validateLastName,)),
                          ],
                        ),
            
                        SizedBox(height: 12,),
            
                        InputField(name: "Email Address", hint: "Name@gmail.com", con: con2,vali: validateEmail,),
            
                        SizedBox(height: 12,),
            
                        InputField(name: "Phone Number", hint: "03xxxxxxx", con: con3,vali: validatePhone),
            
                        SizedBox(height: 12,),
                        InputField(name: "Password", hint: "cc@.233", con: con3,vali: validateNewPassword),
            
                        SizedBox(height: 12,),
                        InputField(name: "Confirm Password", hint: "Re-Enter please", con: con4,vali: validateConfirmPassword),
            
                        InkWell(
                          onTap: (){
                            if(formKey.currentState!.validate()){
                              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Profile()));
                            }
                          },
                          child: Container(
                            margin: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.red,
                            ),
                            height: 40,
                            width: double.infinity,
                            child: Center(
                              child: Text("Send Now",style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20
                              ),),),),
                        ),
            
                      ],
                    ),
                  ),
            
            
            
                ]
            ),
          ),
        ),
      ),
    );
  }
}
