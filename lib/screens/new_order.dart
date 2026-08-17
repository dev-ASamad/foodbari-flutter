import 'package:flutter/material.dart';
import 'package:foodbari/widgets/app_bottom_navigation.dart';
import 'package:foodbari/widgets/category_item.dart';
import 'package:foodbari/widgets/product_card.dart';

import '../data/dummy_data.dart';

class NewOrder extends StatefulWidget {
  const NewOrder({super.key});

  @override
  State<NewOrder> createState() => _NewOrderState();
}

class _NewOrderState extends State<NewOrder> {
  bool value=true;
  bool val=false;

  @override
  Widget build(BuildContext context) {
    final height=MediaQuery.sizeOf(context).height;
    final width=MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(8),
          height: double.infinity,
          width: double.infinity,
          color: Colors.white,
          child: Stack(
              children:[
        
                Transform.translate(
                  offset: Offset(-width * 0.10,-height*0.20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(250),
                    child: Container(
                      height: height*0.35,
                      width: width*0.47,
                      decoration: BoxDecoration(
                        color: Colors.red,
                      ),
                    ),
                  ),),
        
                Column(
                    children: [
                      Row(
                        children: [
        
                          SizedBox(width: width*0.07,),
        
                          Icon(Icons.my_location,color: Colors.white,),
                          Text("Select Location",style: TextStyle(color: Colors.grey),),
                          Expanded(child: Transform.translate(offset: Offset(-width*0.05, 0),child: Icon(Icons.keyboard_arrow_down_outlined,color: Colors.grey,))),


                          ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(25)
                            ,child: Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(color: Colors.red),
                            child: Row(
                              children: [
                                Text("Online",style: TextStyle(
                                    color: Colors.white
                                ),),
                                Switch(activeTrackColor: Colors.red,value: value, onChanged: (val){
                                  setState(() {
                                    value=val;
                                  });
                                }),
                              ],),),
                          ),
        
                          SizedBox(width: width*0.02,),
        
                          Icon(Icons.notifications,color:Colors.black54),
                        ],
                      ),
        
                      SizedBox(height: 8,),
        
                      Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: height*0.06,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(color: Colors.grey,
                                        blurRadius: 20,
                                        spreadRadius: 4,
                                        offset: Offset(0, 4),),
                                    ]
                                ),
        
                                child: Row(
                                  children: [
                                    Icon(Icons.search),
                                    Text("Search"),
                                  ],
                                ),
                              ),
                            ),
        
                            SizedBox(width: width*0.02,),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                  height: height*0.07,
                                  width: width*0.07,
                                  decoration: BoxDecoration(
                                      color: Colors.red
                                  ),
                                  child: Icon(Icons.tune,color: Colors.white,)),
                            )
                          ]),
                    ]),
        
        
                Transform.translate(offset: Offset(0,height*0.18),
                  child: CategoryItem(one: Colors.white, two: Colors.red, three: Colors.white, height: height, width: width),
                ),
                data ?
                Column(
                  children: [
                    Expanded(
                      child: Transform.translate(
                        offset: Offset(0, height * 0.25),
                        child: ListView.builder(
                          itemCount: 8,
                          itemBuilder: (context, index) {
                            return ProductCard(isTwoButtons: true, button1: "Decline",
                              button2: "Accept",);
                          },
                        ),
                      ),
                    ),
                  ],
                )
                    : Column(
                  children: [
                    Image.asset("assets/images/logos/empty_cart.png",height: height*0.4,width: width*0.4,),
                    Text("No Order Yet!",style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25
                    ),)
                  ],
                ),
              ]),
        ),
      ),

      bottomNavigationBar: AppBottomNavigation(selectedIndex: 0),
    );
  }
}
