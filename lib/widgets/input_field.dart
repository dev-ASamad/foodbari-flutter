

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class InputField extends StatefulWidget {
  String name;
  String hint;
  TextEditingController con;
  bool hide;

  String? Function(String?) vali;


  InputField({super.key, required this.name, required this.hint, required this.con, this.hide=false, required this.vali});

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  bool click=true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: click ? widget.hide : !widget.hide,
      decoration: InputDecoration(
        suffixIcon: widget.hide ? IconButton(onPressed: (){setState((){ if(click){click=false;}else{click=true;}});}, icon:Icon(click ? Icons.visibility : Icons.visibility_off)) : null,
        label:Text(widget.name,style: TextStyle(color: Colors.grey),),
        hint: Text(widget.hint,style: TextStyle(color: Colors.grey)),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: Colors.grey,
                width: 2
            )
        ),
        filled: true,
        fillColor: Color(0xFFFFF5F5),
      ),
      controller: widget.con,
      validator: widget.vali,
      autovalidateMode: AutovalidateMode.onUserInteraction,
    );
  }
  }

