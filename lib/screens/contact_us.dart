import 'package:flutter/material.dart';
import 'package:foodbari/screens/profile.dart';
import 'package:foodbari/widgets/input_field.dart';



class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
  
  final con1=TextEditingController();
  final con2=TextEditingController();
  final con3=TextEditingController();
  final con4=TextEditingController();
  final con5=TextEditingController();

  final formKey=GlobalKey<FormState>();

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }

    if (!value.contains("@") || !value.contains(".")) {
      return "Enter a valid email";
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

  String? validateSubject(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Subject is required";
    }

    return null;
  }

  String? validateMessage(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Message is required";
    }

    if (value.trim().length < 5) {
      return "Message is too short";
    }

    return null;
  }


  @override
  Widget build(BuildContext context) {

    final height=MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: formKey,
        child: SafeArea(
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
          
                          Text("Contact Us",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),),
          
                        ],
                      ),
                    ),),
          
                  Padding(padding: EdgeInsets.fromLTRB(8,30,8,8),
          
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
          
                        Text("Send Us A Message",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
          
                        SizedBox(height: 16,),
                        InputField(name: "Email", hint: "Name@gmail.com", con: con1,vali: validateEmail,),
          
                        SizedBox(height: 12,),
                        InputField(name: "Phone", hint: "03xxxxxxx", con: con3,vali: validatePhone),
          
                        SizedBox(height: 12,),
                        InputField(name: "Subject", hint: "need help", con: con3,vali: validateSubject,),
          
                        SizedBox(height: 12,),
                        InputField(name: "Message", hint: "call me please", con: con4,vali: validateMessage,),
          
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
          
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
          
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.mail,color: Colors.redAccent,size: height*0.05,),
                                Text("Mail Address \n"
                                    "abdulsamadabbasi010@gmail.com",style: TextStyle(color: Colors.grey),),
                              ],
                            ),
          
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
          
                                Icon(Icons.call,color: Colors.redAccent,size: height*0.05,),
                                Text("Phone Number \n"
                                    "0349-9437200",style: TextStyle(color: Colors.grey),)
          
          
                              ],
                            )
          
                          ],
                        ),
          
                        SizedBox(height: height*0.03,),
          
                        Icon(Icons.pin_drop,color: Colors.redAccent,size: height*0.05,),
                        Text("Islamabad",style: TextStyle(color: Colors.grey),)
          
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
