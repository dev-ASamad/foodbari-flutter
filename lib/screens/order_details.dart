import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foodbari/screens/home.dart';
import 'package:foodbari/widgets/order_details_card.dart';

class OrderDetails extends StatefulWidget {
  const OrderDetails({super.key});

  @override
  State<OrderDetails> createState() => _OrderDetailsState();
}

class _OrderDetailsState extends State<OrderDetails> {
  bool isClickedButton=false;
  @override
  Widget build(BuildContext context) {

    final width=MediaQuery.sizeOf(context).width;
    final height=MediaQuery.sizeOf(context).height;

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.redAccent,shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(bottomRight: Radius.circular(30))
      ),leading: Container(
        margin: EdgeInsets.all(12),
          decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50)
      ),child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Icon(
          Icons.arrow_back_ios_rounded,
          color: Colors.grey,
          size: 18,
        ),
      ),),title: Text("Order Details",style: TextStyle(color: Colors.white),),),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Icons.shopping_cart,color: Colors.grey,),
                Text("4 items"),

                Expanded(child: SizedBox()),

                Text("4 Products",style: TextStyle(color: Colors.red),),
                Icon(Icons.keyboard_arrow_down)
              ],
            ),
          ),

          Expanded(child: ListView.builder(itemCount:3,itemBuilder: (context,index){
            return OrderDetailsCard(index: index);
          }))
        ],
      ),

      bottomSheet: Container(
        padding: EdgeInsets.fromLTRB(16,0,16,60),
        margin: EdgeInsets.fromLTRB(14,0,14,0),
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(16),topRight: Radius.circular(16)),
            color: Colors.white,
            boxShadow: [
              BoxShadow(color: Colors.grey,blurRadius:8)
            ]
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            GestureDetector(
              onTap: (){
                setState(() {
                  isClickedButton=!isClickedButton;
                });
              },
              child: Icon(Icons.horizontal_rule,size: 50,fontWeight: FontWeight.normal,),
            ),

            isClickedButton ?
            Column(
              children: [

                Text("Bill Details",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),

                Row(
                  children: [
                    Text("Subtotal"),
                    Expanded(child: SizedBox()),
                    Icon(Icons.attach_money),
                    Text("912.00")
                  ],
                ),

                Row(
                  children: [
                    Text("Discount",style: TextStyle(color: Colors.red),),
                    Expanded(child: SizedBox()),
                    Text("(-) ",style: TextStyle(color: Colors.red)),
                    Icon(Icons.attach_money,color: Colors.red),
                    Text("912.00",style: TextStyle(color: Colors.red))
                  ],
                ),

                Divider(color: Colors.grey,),

                Row(
                  children: [
                    Text("Coupon Discount",style: TextStyle(color: Colors.red),),
                    Expanded(child: SizedBox()),
                    Text("(-) ",style: TextStyle(color: Colors.red)),
                    Icon(Icons.attach_money,color: Colors.red),
                    Text("05.00",style: TextStyle(color: Colors.red))
                  ],
                ),

                Row(
                  children: [
                    Text("Delivery Fee",style: TextStyle(color: Colors.green),),
                    Expanded(child: SizedBox()),
                    Text("(+) ",style: TextStyle(color: Colors.red)),
                    Icon(Icons.attach_money,color: Colors.red),
                    Text("30.00",style: TextStyle(color: Colors.red))
                  ],
                ),

                Divider(color: Colors.grey,),

                Row(
                  children: [
                    Text("Order Amount",style: TextStyle(fontWeight: FontWeight.bold),),
                    Expanded(child: SizedBox()),
                    Icon(Icons.attach_money),
                    Text("900.00",style: TextStyle(fontWeight: FontWeight.bold),),

                  ],
                ),
              ],
            ) :
            Row(
              children: [
                Text("Order Amount",style: TextStyle(fontWeight: FontWeight.bold),),
                Expanded(child: SizedBox()),
                Icon(Icons.attach_money),
                Text("900.00",style: TextStyle(fontWeight: FontWeight.bold),),

              ],
            ),

            GestureDetector(
              onHorizontalDragUpdate: (details){
                showDialog(context: context, builder: (context){
                  return AlertDialog(
                    content: Column(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        Image.asset("assets/images/logos/currency_exchange.png",width: width*0.40,height: height*0.40,),

                        Text("Do You Collect Money?",style: TextStyle(fontWeight: FontWeight.bold),),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.attach_money,color: Colors.red,),
                            Text("900.00",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.red))
                          ],
                        ),
                      ],
                    ),

                    actions: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap:(){
                                Navigator.pop(context);
                                              },
                              child: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.black87,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                                child: Center(child: Text("No",style: TextStyle(color: Colors.white),)),
                              ),
                            ),
                          ),

                          SizedBox(width: width*0.01,),

                          Expanded(
                            child: GestureDetector(
                              onTap:(){
                                showDialog(context: context, builder: (context){
                                  return AlertDialog(
                                    backgroundColor: Colors.white,
                                   content: Column(
                                     mainAxisSize: MainAxisSize.min,
                                     children: [
                                      Image.asset("assets/images/logos/successful.jpg"),
                                       Text("Order Successfully Delivered",style: TextStyle(fontSize: 25,color: Colors.black,fontWeight: FontWeight.bold),),
                                       SizedBox(height: 8,),
                                       Container(
                                         padding: EdgeInsets.all(12),
                                         decoration: BoxDecoration(
                                           color: Color(0xFFFFBABA),
                                           borderRadius: BorderRadius.circular(3)
                                         ),
                                         child: Text("Invoice: GR-44234",style: TextStyle(color: Colors.redAccent,fontWeight: FontWeight.bold),),
                                       ),
                                       SizedBox(height: 8,),
                                     ],
                                   ),

                                    actions: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: (){
                                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Home()));
                                              },
                                              child: Container(
                                                margin:EdgeInsets.all(10),
                                                padding: EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                  color: Colors.redAccent,
                                                  borderRadius: BorderRadius.circular(3),
                                                ),
                                                child: Center(child: Text("Back to Home",style: TextStyle(color: Colors.white),)),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  );
                                });
                              },
                              child: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.redAccent,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                                child: Center(child: Text("Yes",style: TextStyle(color: Colors.white),)),
                              ),
                            ),
                          )

                        ],
                      ),
                    ],
                  );
                });
              },
              child: Container(decoration: BoxDecoration(
                color: Colors.white70,
                border: Border.all(color: Colors.grey,width: 1),
              ),
              child: Row(
                children: [
                  Container(color: Colors.redAccent,child: Icon(Icons.double_arrow,color: Colors.white,size: 35,),),
                  SizedBox(width: width*0.2,),
                  Text("Swipe to Confirm Delivery",style: TextStyle(color: Colors.redAccent,fontWeight: FontWeight.bold),)
                ],
              ),),
            )

          ],
        ),
      ),

    );
  }
}
