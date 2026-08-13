import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foodbari/screens/cooking.dart';
import 'package:foodbari/screens/new_order.dart';

import '../screens/home.dart';

class CategoryItem extends StatefulWidget {
  var height,width;
  Color one,two,three;
  CategoryItem({super.key,required this.one, required this.two, required this.three, required this.height,required this.width});

  @override
  State<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> {

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(1),
      decoration: BoxDecoration(
        border: Border.all(width: 0.1,color: Colors.black),
      ),
      height: widget.height*0.05,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(onTap:(){
            setState(() {
              widget.one=Colors.red;
              widget.two=Colors.white;
              widget.three=Colors.white;
            });
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Home()));
          },child: Container(height: widget.height*0.05,color:widget.one,child: Center(child: Text("Active(12)")))),

          GestureDetector(onTap:(){
            setState(() {
              widget.one=Colors.white;
              widget.two=Colors.red;
              widget.three=Colors.white;
            });
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> NewOrder()));
          },child: Container(height: widget.height*0.05,color: widget.two,child: Center(child: Text("New Order(03)"))),),

          GestureDetector(onTap:(){
            setState(() {
              widget.one=Colors.white;
              widget.two=Colors.white;
              widget.three=Colors.red;
            });
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Cooking(isHome: true)));
          },child:Container(height: widget.height*0.05,color: widget.three,child:Center(child:Text("Cooking(07")),
          ))],
      ),
    );
  }
}
