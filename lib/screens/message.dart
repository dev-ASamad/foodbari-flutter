import 'package:flutter/material.dart';
import 'package:foodbari/widgets/app_bottom_navigation.dart';

import 'chat.dart';

class Message extends StatefulWidget {
  const Message({super.key});

  @override
  State<Message> createState() => _MessageState();
}

class _MessageState extends State<Message> {

  final List l=[
    "assets/images/peoples/pic1.PNG",
    "assets/images/peoples/pic2.PNG",
    "assets/images/peoples/pic3.PNG"
  ];

  final List l2=[
    "Abdul Samad",
    "Nadir",
    "Malik"
  ];

  final List l3=[
    "this is going on",
    "rate should be heigh",
    "i have ever heared"
  ];

  final List l4=[
    3,3,3
  ];

  @override
  Widget build(BuildContext context) {
    final width=MediaQuery.sizeOf(context).width;
    final height=MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [

          Container(
            height: height*0.1,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.redAccent,
                borderRadius: BorderRadius.only(bottomRight: Radius.circular(30))
            ),
          ),
      Row(
      children: [
      Expanded(
        child: Transform.translate(
          offset: Offset(0,-height*0.03),
          child: Container(
            margin: EdgeInsets.fromLTRB(20,0,20,8),
            padding: EdgeInsets.all(10),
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
                Text("Search Name.."),
              ],
            ),
          ),
        ),
      )
        ],
      ),
        
        Expanded(
          child: ListView.builder(itemCount:l.length,
              shrinkWrap: true,
              itemBuilder: (context,index){
            return  GestureDetector(

              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Chat(l: l, l2: l2, index : index)));
              },

              child: Column(
                  children: [
              Container(
                padding: EdgeInsets.fromLTRB(16,8,16,8),
                decoration: BoxDecoration(
                  ),
                child: Row(
                      children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(145),
                        child: Image.asset(l[index],fit: BoxFit.cover,height:height*0.1,
                          width: width*0.14,),
                      ),
              
                        SizedBox(width: width*0.05,),
              
                        Expanded(
                          child: Column(
                            crossAxisAlignment:CrossAxisAlignment.start,
                            children: [
                              Text("${l2[index]}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
              
                              Text("${l3[index]}",style: TextStyle(color: Colors.grey),),
                            ],
                          ),
                        ),
              
                        Column(
                          children: [
                            Container(
                              width:20,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                color: Colors.red
                              ),
                              child: Center(child: Text("${l4[index]}",style: TextStyle(color: Colors.white),)),
                            ),
              
                            Text("${l4[index]}:54 PM",style: TextStyle(color: Colors.grey),)
                          ],
                        )
                      ],
                    ),
                ),
              
                    Divider(color: Colors.grey,)
              ]),
            );
          }),
        )
        ]
      ),
      bottomNavigationBar: AppBottomNavigation(selectedIndex: 1),
    );
  }
}
