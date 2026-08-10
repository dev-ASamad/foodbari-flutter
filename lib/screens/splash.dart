import 'package:flutter/material.dart';

import '../theme/app_constants.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/backgrounds/splash_background.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [

              Image.asset("assets/images/logos/logo.png"),

              Text("$appName",style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 25
              ),),

              Text("Delivery Man")
            ],
          ),
        )
    );
  }
}
