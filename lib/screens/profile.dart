import 'package:flutter/material.dart';
import 'package:foodbari/screens/login.dart';
import 'package:foodbari/screens/message.dart';
import 'package:foodbari/screens/profile_edit.dart';
import 'package:foodbari/screens/terms_and_conditions.dart';
import 'package:foodbari/widgets/app_bottom_navigation.dart';

import '../theme/app_constants.dart';
import 'about_app.dart';
import 'contact_us.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {

    final width=MediaQuery.sizeOf(context).width;
    final height=MediaQuery.sizeOf(context).height;

    return Scaffold(

      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          
          
            Stack(
              alignment: Alignment.topLeft,
          children:[
          
            Container(
              padding: EdgeInsets.all(16),
            height: height*0.25,
            width: double.infinity,
            decoration: BoxDecoration(
                color: Colors.redAccent,
                borderRadius: BorderRadius.only(bottomRight: Radius.circular(30))
            ),
          ),
          
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset("assets/images/logos/logo.png",height: height*0.10,width:width*0.10,color: Colors.white,),
                  Column(
                    children: [
                      Text("$appName",style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20
                      ),),
          
                      Text("       -----Delivery Man",style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 10
                      ))
                    ],
                  ),
          
                  Expanded(child: SizedBox()),
          
                  Text("Abdul Samad",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                  SizedBox(width: 3,),
                  GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileEdit()));
                    },
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(245),
                          child: Image.asset("assets/images/peoples/pic3.PNG",fit: BoxFit.cover,height:width*0.15,
                            width: width*0.15,),
                        ),
          
          
                        Transform.translate(
                          offset: Offset(width*0.055, -height*0.03),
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
          
                      ],
                    ),
          
          
          
                  ),
          
                ],
              ),
            ),
          
            Transform.translate(
              offset: Offset(0, height*0.15),
              child: Center(
                child: Container(
                  width: width*0.7,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 4
                      )
                    ],
                    borderRadius: BorderRadius.circular(4)
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                    
                        Column(
                          children: [
                    
                            Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                color: Colors.black12
                              ),
                              child: Text("07",style: TextStyle(color: Colors.redAccent,fontWeight: FontWeight.bold,fontSize: 30),),
                            ),
                    
                            Text("Active",style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),),
                    
                          ],
                        ),
          
                        SizedBox(width: 8,),
                    
                        Column(
                          children: [
                    
                            Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(40),
                                  color: Colors.black12
                              ),
                              child: Text("12",style: TextStyle(color: Colors.redAccent,fontWeight: FontWeight.bold,fontSize: 30),),
                            ),
                    
                            Text("New Order",style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),),
                    
                          ],
                        ),
          
                        SizedBox(width: 8,),
                    
                        Column(
                          children: [
                    
                            Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(40),
                                  color: Colors.black12
                              ),
                              child: Text("05",style: TextStyle(color: Colors.redAccent,fontWeight: FontWeight.bold,fontSize: 30),),
                            ),
                    
                            Text("Cooking",style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),),
                    
                          ],
                        ),
          
                        SizedBox(width: 8,),
                    
                        Column(
                          children: [
                    
                            Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(40),
                                  color: Colors.black12
                              ),
                              child: Text("23",style: TextStyle(color: Colors.redAccent,fontWeight: FontWeight.bold,fontSize: 30),),
                            ),
                    
                            Text("Delivered",style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),),
                    
                          ],
                        )
                    
                    
                      ],
                    ),
                  ),
                ),
              ),
            )
          
          ]),
          
              Padding(
                padding: const EdgeInsets.fromLTRB(25,55,8,8),
                child: Column(
                  children: [
          
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Message()));
                      },
                      child: Row(
                        children: [
                          Icon(Icons.wechat_outlined,color: Colors.red,),
                          SizedBox(width: width*0.03,),
                          Text("Chats",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.grey),)
                        ],
                      ),
                    ),
          
                    SizedBox(height: height*0.02,),
          
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>TermsAndConditions()));
                      },
                      child: Row(
                        children: [
                          Icon(Icons.quick_contacts_dialer,color: Colors.red,),
                          SizedBox(width: width*0.03,),
                          Text("Terms & Condition",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.grey),)
                        ],
                      ),
                    ),
          
                    SizedBox(height: height*0.02,),
          
                    GestureDetector(
                      onTap: (){
                        showDialog(context: context, builder: (context){
                          return AlertDialog(
                           title: Text("Privacy Policy"),
                           content: Text("We respect your privacy and are committed to protecting your personal information. We only collect information necessary to provide and improve our services.\n"
          
                               "Your information is kept secure and is not sold or shared with third parties except where required to provide the service or comply with the law.\n"
          
                               "By using this app, you agree to this Privacy Policy."),
          
                              actions: [ElevatedButton(onPressed: (){Navigator.pop(context);}, child: Text("OK"))],
                          );
                        });
                      },
                      child: Row(
                        children: [
                          Icon(Icons.privacy_tip_rounded,color: Colors.red,),
                          SizedBox(width: width*0.03,),
                          Text("Privacy Policy",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.grey),)
                        ],
                      ),
                    ),
          
                    SizedBox(height: height*0.02,),
          
                    GestureDetector(
                      onTap: (){
                        showDialog(context: context, builder: (context){
                          return AlertDialog(
                            title: Text("About Us"),
                            content: Text("$appName is a convenient food and delivery platform designed to make ordering and managing food services simple and reliable. We aim to provide users with an easy-to-use experience, quality service, and convenient solutions for their everyday needs."),
          
                            actions: [ElevatedButton(onPressed: (){Navigator.pop(context);}, child: Text("OK"))],
                          );
                        });
                      },
                    child: Row(
                        children: [
                          Icon(Icons.contact_support,color: Colors.red,),
                          SizedBox(width: width*0.03,),
                          Text("About Us",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.grey),)
                        ],
                      ),
                    ),
          
                    SizedBox(height: height*0.02,),
          
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ContactUs()));
                      },child:  Row(
                        children: [
                          Icon(Icons.support_agent,color: Colors.red,),
                          SizedBox(width: width*0.03,),
                          Text("Contact Us",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.grey),)
                        ],
                      ),
                    ),
          
                    SizedBox(height: height*0.02,),
          
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>AboutApp()));
                      },
                      child: Row(
                        children: [
                          Icon(Icons.info,color: Colors.red,),
                          SizedBox(width: width*0.03,),
                          Text("App Info",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.grey),)
                        ],
                      ),
                    ),
          
                    SizedBox(height: height*0.02,),
          
                    GestureDetector(
                      onTap: (){
                        showDialog(context: context, builder: (context){
                          return AlertDialog(
                            title: Text("About the Developer"),
                            content: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                      
                                      
                                  SizedBox(height: 10),
                                      
                                  Text(
                                    "Abdul Samad is a Flutter Developer specializing in "
                                        "building modern, responsive, and user-friendly mobile "
                                        "applications using Flutter and Dart.",
                                  ),
                                      
                                  SizedBox(height: 16),
                                      
                                  Text("📧 Email: abdulsamadabbasi010@gmail.com"),
                                      
                                  SizedBox(height: 16),
                                      
                                  Text("💻 GitHub: https://github.com/abdulsamad010"),
                                      
                                  SizedBox(height: 16),
                                      
                                  Text(
                                    "🔗 LinkedIn: https://www.linkedin.com/in/abdulsamad010/",
                                  ),
                                      
                                  SizedBox(height: 16),
                                      
                                  Text(
                                    "🌐 Portfolio: "
                                        "https://abdulsamad010.github.io/flutter-web-portfolio-v1/",
                                  ),
                                      
                                  SizedBox(height: 16),
                                      
                                  Text(
                                    "▶️ YouTube: https://www.youtube.com/@abdulsamad010",
                                  ),
                                      
                                  SizedBox(height: 20),
                                      
                                  Text(
                                    "Feel free to reach out for collaboration, feedback, "
                                        "or professional opportunities.",
                                  ),
                                ],
                              ),
                            ),
                            actions: [ElevatedButton(onPressed: (){Navigator.pop(context);}, child: Text("OK"))],
                          );
                        });
                      },child: Row(
                        children: [
                          Icon(Icons.person,color: Colors.red,),
                          SizedBox(width: width*0.03,),
                          Text("About the Developer",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.grey),)
                        ],
                      ),
                    ),
          
          
                    SizedBox(height: height*0.02,),
          
                    GestureDetector(
                      onTap: (){
          
          
                        showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
          
          
                                    children: [
          
                                      Icon(Icons.logout,color: Colors.redAccent,size: width*0.3,),
          
                                      Text("Are you sure You want to Sign Out",style: TextStyle(fontWeight: FontWeight.bold),),
          
                                    ],
                                  ),
          
                                  actions: [
                                    Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Expanded(
                                            child: GestureDetector(
                                              onTap:(){
                                                Navigator.pop(context);
                                              },
                                              child: Container(
                                                padding: EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                  color: Colors.black87,
                                                  borderRadius: BorderRadius.circular(3),
                                                ),
                                                child: Center(child: Text("Not Now",style: TextStyle(color: Colors.white),)),
                                              ),
                                            ),
                                          ),
          
                                          SizedBox(width: width*0.01,),
          
                                          Expanded(
                                            child: GestureDetector(
                                              onTap:(){
                                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
                                              },
                                              child: Container(
                                                padding: EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                  color: Colors.redAccent,
                                                  borderRadius: BorderRadius.circular(3),
                                                ),
                                                child: Center(child: Text("Yes",style: TextStyle(color: Colors.white),)),
                                              ),
                                            ),
                                          ),
          
          
                                        ])]
                              );}
                        );},
                      child: Row(
                        children: [
                          Icon(Icons.logout,color: Colors.red,),
                          SizedBox(width: width*0.03,),
                          Text("Sign Out",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.grey),)
                        ],
                      ),
                    ),
          
          
                  ],
                ),
              )
          
          ]),
        ),
      ),


      bottomNavigationBar: AppBottomNavigation(selectedIndex: 3),
    );
  }
}
