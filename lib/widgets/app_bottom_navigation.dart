import 'package:flutter/material.dart';

class AppBottomNavigation extends StatelessWidget {
 AppBottomNavigation({super.key});
 int selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(

      currentIndex: selectedIndex,

      onTap: (index){
        selectedIndex=index;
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
