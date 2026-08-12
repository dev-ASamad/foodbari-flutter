import 'package:flutter/material.dart';

import '../data/dummy_data.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool value=true;
  bool val=false;
  Color one=Colors.red,two=Colors.white,three=Colors.white;
  @override
  Widget build(BuildContext context) {
    final height=MediaQuery.sizeOf(context).height;
    final width=MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(8),
          height: double.infinity,
          width: double.infinity,
      color: Colors.white,
      child: Column(
        children:[ Stack(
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
                Text("Select Location",style: TextStyle(color: Colors.white),),
                Icon(Icons.keyboard_arrow_down_outlined,color: Colors.white,),

                SizedBox(width: width*0.25,),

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
                    child: Icon(Icons.filter_list_alt,color: Colors.white,)),
                )
              ]),
              ]),
            ]),

Transform.translate(offset: Offset(0,-height*0.18), child: Container(
  decoration: BoxDecoration(
    border: Border.all(width: 0.1,color: Colors.black),
  ),
  height: height*0.05,
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      GestureDetector(onTap:(){
        setState(() {
          one=Colors.red;
          two=Colors.white;
          three=Colors.white;
        });
      },child: Container(height: height*0.05,color:one,child: Center(child: Text("Active(12)")))),

      GestureDetector(onTap:(){
        setState(() {
          one=Colors.white;
          two=Colors.red;
          three=Colors.white;
        });
      },child: Container(height: height*0.05,color: two,child: Center(child: Text("New Order(03)"))),),

      GestureDetector(onTap:(){
    setState(() {
    one=Colors.white;
    two=Colors.white;
    three=Colors.red;
    });
    },child:Container(height: height*0.05,color: three,child:Center(child:Text("Cooking(07")),
    ))],
  ),
)
),
          data ?

              ListView.builder(itemBuilder: (context,index){
              return Text("fjfdsk");} )
                      : Image.asset("assets/images/logos/empty_cart.png"),
]),
      ));
  }
}
