import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class Chat extends StatefulWidget {
  final List l,l2;
  int index;
  Chat({super.key,required this.l,required this.l2,required this.index});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {

  final myController=TextEditingController();

  final scrollCon=ScrollController();

  List<bool> isMyMsg=[false,false,false,true];

  List<String> Msg=[
    "Assalikum,",
    "Ksa ho?",
    "???",
    "w.Slam"
  ];

  void sendMyMsg(){
    Msg.add(myController.text);
    isMyMsg.add(true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollCon.jumpTo(
        scrollCon.position.maxScrollExtent,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final width=MediaQuery.sizeOf(context).width;
    final height=MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: (){
            Navigator.pop(context);
          },
          child: Container(
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
             blurRadius: 4,
            ),
          ]
                ),
                child: Icon(Icons.arrow_back_ios,color: Colors.grey,size: 20,),
                ),
        ),title: Text("Chat",style: TextStyle(fontWeight: FontWeight.bold),),),

      body: Padding(
        padding: const EdgeInsets.fromLTRB(20,0,20,60),
        child: Column(
          children: [

            Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(12)
              ),
              child: Row(

                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(145),
                    child: Image.asset(widget.l[widget.index],fit: BoxFit.cover,height:height*0.1,
                      width: width*0.14,),
                  ),

                  SizedBox(width: 12,),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("${widget.l2[widget.index]}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                      Row(
                        children: [
                          Icon(Icons.star,color: Colors.red,),
                          Text("3.6",style: TextStyle(color: Colors.grey),)
                        ],
                      ),

                      SizedBox(height: 8),

                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: Colors.green
                        ),child: Text("Call Now",style: TextStyle(color: Colors.white),),
                      )
                    ],
                  )
                ],
              ),
            ),


            Expanded(child: ListView.builder(
              controller: scrollCon,
                itemCount:Msg.length,
                itemBuilder: (context,index){
              return Column(
                children: [

              isMyMsg[index] ? Align(
                alignment: Alignment.topRight,
                child: Container(
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child:  Text("${Msg[index]}",style: TextStyle(color: Colors.white),)
                    ),
              )

                      : Align(
                        alignment: Alignment.topLeft,
                        child: Container(
                                          padding: EdgeInsets.all(10),
                                          margin: EdgeInsets.all(16),
                                          decoration: BoxDecoration(
                                          color: Colors.black12,
                                          borderRadius: BorderRadius.circular(20)
                                          ),
                                          child: Text("${Msg[index]}",style: TextStyle(color: Colors.black),)
                                      ),
                      )
                ],
              );
            })),


            Container(
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(26)
              ),
              child: Row(
                children: [
                  Container(
                    margin:EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(25)
                    ),
                    child: IconButton(onPressed: (){

                    }, icon: Icon(Icons.camera_alt_rounded,color:Colors.white)),
                  ),
                  
                  

                  Expanded(
                    child: TextField(
                      controller: myController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hint: Text("Message.....",style: TextStyle(color: Colors.grey),)
                      ),
                    ),
                  ),

                  IconButton(onPressed: (){}, icon: Icon(Icons.mic,color: Colors.grey,)),

                  IconButton(onPressed: (){}, icon: Icon(Icons.topic_sharp,color: Colors.grey,)),

                  IconButton(onPressed: (){}, icon: Icon(Icons.emoji_emotions,color: Colors.grey,)),

                  Container(
                    margin:EdgeInsets.all(4),
                    decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(25)
                    ),
                    child: IconButton(onPressed: (){
                      if(myController.text.trim()!=""){
                        sendMyMsg();
                        setState(() {
                        });
                        myController.clear();
                      }
                    }, icon: Icon(Icons.send,color:Colors.white)),
                  ),

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
