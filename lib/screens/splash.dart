import 'package:flutter/material.dart';

import '../theme/app_constants.dart';
import 'app_intro_1.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {


  void wait() async{
    await Future.delayed(Duration(seconds: 3));

    if(mounted){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => AppIntro1()));
    }
  }

  @override
  void initState(){
    wait();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final height=MediaQuery.sizeOf(context).height;
    final width=MediaQuery.sizeOf(context).width;
    return Scaffold(
        body:Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/backgrounds/splash_background.png',),

              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Image.asset("assets/images/logos/logo.png",height: height*0.25,width: width*0.25,),

                Text("$appName",style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 45
                ),),

                Text("-----Delivery Man",style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 35
                ))
              ],
            ),
          ),
        )
    );
  }
}

