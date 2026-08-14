import 'package:flutter/material.dart';

import 'app_intro_2.dart';
import 'login.dart';

class AppIntro3 extends StatefulWidget {
  const AppIntro3({super.key});

  @override
  State<AppIntro3> createState() => _AppIntro3State();
}

class _AppIntro3State extends State<AppIntro3> {
  @override
  Widget build(BuildContext context) {
    final height=MediaQuery.sizeOf(context).height;
    final width=MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Container(
        height: height,
        width: width,
        padding: EdgeInsets.all(8),
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logos/successful.jpg",height: height*0.40,width: width*0.90,),

            SizedBox(height: height*0.15,),

            Text("Hunger needs Food, Food needs FoodBari", style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 15
            ),),

            Text("Become Trusted Rider by Delivering Food on Time", style: TextStyle(
                color: Colors.black,
                fontSize: 10
            ),),

            SizedBox(height: height*0.05,),

            Row(children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(26),
                child: Container(
                  color: Colors.grey,
                  height: 9,
                  width: 10,
                ),
              ),

              SizedBox(width: 3,),

              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(26),
                child: Container(
                  color: Colors.grey,
                  height: 9,
                  width: 10,
                ),
              ),

              SizedBox(width: 3,),

              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(26),
                child: Container(
                  color: Colors.red,
                  height: 9,
                  width: 10,
                ),
              ),

              Expanded(child: SizedBox()),

              GestureDetector(
                onTap: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder:(context) => Login()));
                },
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(50),
                  child: Container(
                    color: Colors.red,
                    height: 90,
                    width: 90,
                    child: Center(
                      child: Text("Next",style: TextStyle(
                          color: Colors.white,
                          fontSize: 20
                      ),),
                    ),
                  ),
                ),
              )

            ],),
          ],
        ),
      ),
    );
  }
}
