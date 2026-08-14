import 'package:flutter/material.dart';
import 'package:foodbari/screens/cooking.dart';
import 'package:foodbari/screens/message.dart';
import 'package:foodbari/screens/profile.dart';

import '../screens/home.dart';

class AppBottomNavigation extends StatefulWidget {
  int selectedIndex;
  AppBottomNavigation({super.key,required this.selectedIndex});

  @override
  State<AppBottomNavigation> createState() => _AppBottomNavigationState();
}

class _AppBottomNavigationState extends State<AppBottomNavigation> {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(

      currentIndex: widget.selectedIndex,

      onTap: (index){

        setState(() {
          widget.selectedIndex=index;
        });

        if(index==0){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Home()));
        }

        if(index==1){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Message()));
        }

        if(index==2){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Cooking(isHome: false)));
        }

        if(index==3){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Profile()));
        }
      },

      backgroundColor: Colors.white,
      selectedItemColor: Colors.red,
      unselectedItemColor: Colors.grey,


      items:[
        BottomNavigationBarItem(icon: Icon(Icons.home),
            label: "Home"),

        BottomNavigationBarItem(icon: Icon(Icons.mail),
            label: "Message"),

        BottomNavigationBarItem(icon: Icon(Icons.card_travel_rounded),
            label: "Order"),

        BottomNavigationBarItem(icon: Icon(Icons.person),
            label: "Profile"),
      ],
    );
  }
}

