import 'package:flutter/material.dart';

import 'app_intro_3.dart';
import 'login.dart';


class AppIntro2 extends StatefulWidget {
  const AppIntro2({super.key});

  @override
  State<AppIntro2> createState() => _AppIntro2State();
}

class _AppIntro2State extends State<AppIntro2> {
  @override
  Widget build(BuildContext context) {
    final height=MediaQuery.sizeOf(context).height;
    final width=MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Container(
        height: height,
        width: width,
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            Color(0xFFFFB3B3),
            Colors.white,
          ],begin: Alignment.bottomCenter,end: Alignment.center
          ),),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logos/app_intro_logo2.png",height: height*0.40,width: width*0.90,),

            SizedBox(height: height*0.15,),

            Text("Enable Your Location", style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
            ),),

            Text("Explore the world without getting lost and keep the track of your location", style: TextStyle(
                color: Colors.black,
                fontSize: 10
            ),),

            SizedBox(height: height*0.05,),

              Center(
                child:GestureDetector(
                  onTap: (){

                  },
                  child:Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Colors.red,
                      ),
                      height: 40,
                      width: width*0.97,
                      child: Center(
                        child: Text("Enable Location",style: TextStyle(
                            color: Colors.white,
                            fontSize: 20
                        ),),),),),
              ),

            SizedBox(height: 16,),

            Center(child: TextButton(onPressed: (){Navigator.pushReplacement(context, MaterialPageRoute(builder:(context) => AppIntro3()));} ,child: Text("Not Now",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color:Colors.black87,decoration: TextDecoration.underline,),))),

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
              color: Colors.red,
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
          ])

          ],
        ),
      ),
    );
  }
}
