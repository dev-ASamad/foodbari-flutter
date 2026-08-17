import 'package:flutter/material.dart';
import 'package:foodbari/widgets/app_bottom_navigation.dart';



class AboutApp extends StatefulWidget {
  const AboutApp({super.key});

  @override
  State<AboutApp> createState() => _AboutAppState();
}

class _AboutAppState extends State<AboutApp> {

  @override
  Widget build(BuildContext context) {

    final height=MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
            children: [
        
              Container(
                padding: EdgeInsets.all(8),
                height: height*0.1,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.only(bottomRight: Radius.circular(30))
                ),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(onPressed: (){
                    Navigator.pop(context);
                  }, icon: Icon(Icons.arrow_back_ios,color: Colors.white,),
                              ),
                ),),
        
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
                            Text("Search"),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
        
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ExpansionTile(title: Text("Can I customize the app?"),
                children: [
                  Text("Of course. It's your app and it completely belongs to you. "
                      "We have provided few options to customize the app. "
                      "You may find the customization features on the app's dashboard.")
                ],),
              ),
        
              Divider(),
        
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ExpansionTile(title: Text("Can I customize the app?"),
                  children: [
                    Text("Of course. It's your app and it completely belongs to you. "
                        "We have provided few options to customize the app. "
                        "You may find the customization features on the app's dashboard.")
                  ],),
              ),
        
              Divider(),
        
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ExpansionTile(title: Text("Can I earn?"),
                  children: [
                    Text("Of course. It's your app and it completely belongs to you. "
                        "We have provided few options to customize the app. "
                        "You may find the customization features on the app's dashboard.")
                  ],),
              ),
        
              Divider(),
        
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ExpansionTile(title: Text("Anyone can signup?"),
                  children: [
                    Text("Of course. It's your app and it completely belongs to you. "
                        "We have provided few options to customize the app. "
                        "You may find the customization features on the app's dashboard.")
                  ],),
              ),
        
              Divider(),
        
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ExpansionTile(title: Text("How much can I earn?"),
                  children: [
                    Text("Of course. It's your app and it completely belongs to you. "
                        "We have provided few options to customize the app. "
                        "You may find the customization features on the app's dashboard.")
                  ],),
              ),
        
              Divider(),
            ]
        ),
      ),
    );
  }
}
