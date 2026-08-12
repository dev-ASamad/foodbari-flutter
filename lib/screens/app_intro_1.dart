import 'package:flutter/material.dart';

import 'app_intro_2.dart';

class AppIntro1 extends StatefulWidget {
  const AppIntro1({super.key});

  @override
  State<AppIntro1> createState() => _AppIntro1State();
}

class _AppIntro1State extends State<AppIntro1> {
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
            Image.asset("assets/images/logos/app_intro_logo1.png",height: height*0.40,width: width*0.90,),

            SizedBox(height: height*0.15,),

            Text("Earn Money by Delivery our Foods", style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 15
            ),),

            Text("Topcommerce is a online store, It has 50K+ products, you can buy every into a product in easy way", style: TextStyle(
                color: Colors.black,
                fontSize: 10
            ),),

            SizedBox(height: height*0.05,),

            Row(children: [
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

              SizedBox(width: 3,),

              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(26),
                child: Container(
                  color: Colors.grey,
                  height: 9,
                  width: 10,
                ),
              ),

              Expanded(child: SizedBox()),

              GestureDetector(
                onTap: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder:(context) => AppIntro2()));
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
