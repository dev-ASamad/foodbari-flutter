import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foodbari/screens/order_details.dart';

class ProductCard extends StatefulWidget {
  String? button1,button2="";
  bool isTwoButtons;
  ProductCard({super.key,required this.isTwoButtons, required this.button1, this.button2});


  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.all(4),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3),
          color: Colors.white,
          border: Border.all(
              color: Colors.grey,
              width: 1
          )
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text("Jan 23,2022",style: TextStyle(color: Colors.grey)),

              Expanded(child: SizedBox()),

              Text("Order Time",style: TextStyle(color: Colors.red))
            ],
          ),

          Row(
            children: [
              Container(

                decoration: BoxDecoration(
                    color: Color(0xFFFFBABA),
                  borderRadius: BorderRadius.circular(4)
                ),
                padding: EdgeInsets.all(8),
                child: Text("Invoice : GR-44234",style: TextStyle(color: Colors.red)),
              ),

              Expanded(child: SizedBox()),

              Text("23:43PM",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold))
            ],
          ),

          SizedBox(height: 8,),

          Row(
            children: [
              Text("Cash on Delivery",style: TextStyle(color: Colors.grey)),

              Expanded(child: SizedBox()),

              Text("Delivery Time",style: TextStyle(color: Colors.red))
            ],
          ),

          Row(
            children: [
              Icon(Icons.attach_money,color: Colors.red,),
              Text("234.53",style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold)),

              Expanded(child: SizedBox()),

              Text("12.43",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold))
            ],
          ),

          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: (){
                    if(!widget.isTwoButtons){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderDetails()));
                    }
                  },
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3),
                        color: Colors.black87
                    ),
                    child: Center(child: Text("${widget.button1}",style: TextStyle(color: Colors.white),)),
                  ),
                ),
              ),



              widget.isTwoButtons?
              Expanded(
                child: Container(
                  margin: EdgeInsets.all(2),
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      color: Colors.red
                  ),
                  child: Center(child: Text("${widget.button2}",style: TextStyle(color: Colors.white))),
                ),
              ) : SizedBox(),
            ],
          )
        ],
      ),
    );
  }
}

