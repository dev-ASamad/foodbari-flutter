import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foodbari/data/dummy_data.dart';

class OrderDetailsCard extends StatefulWidget {
  int index;
  OrderDetailsCard({super.key,required this.index});

  @override
  State<OrderDetailsCard> createState() => _OrderDetailsCardState();
}

class _OrderDetailsCardState extends State<OrderDetailsCard> {


  @override
  Widget build(BuildContext context) {
    final height=MediaQuery.sizeOf(context).height;
    final width=MediaQuery.sizeOf(context).width;
    return Container(
      margin: EdgeInsets.all(12),
      height:height*0.1,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
              color: Colors.grey,
              width: 1
          ),
          color: Colors.white
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
           Image.network(
              "https://t3.ftcdn.net/jpg/09/99/34/14/360_F_999341409_rj1daCycFncZ7lk5GegfWCyrM1fBXxxG.jpg",
             fit: BoxFit.cover,width: width*0.3,
           ),

          SizedBox(width: 4,),

          Column(
            children: [
              Text("Friendly Burger",style: TextStyle(fontWeight: FontWeight.bold),),
              Row(
                children: [
                  Icon(Icons.attach_money,color: Colors.red,),
                  Text("19.50",style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold),)
                ],
              ),
              Row(
                children: [
                  Text("Quantity:",style: TextStyle(color: Colors.grey,fontWeight: FontWeight.bold),),
                  Text("02",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)
                ],
              )

            ],
          )

        ]
      ),
    );
  }
}

