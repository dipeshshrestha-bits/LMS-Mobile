import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.indigo,

        title: Text("Edit Profile", style: TextStyle(color: Colors.white)),
      ),
      body: Column( 
        children: [ 
          Container( 
            height: 100,
            width: 100,
            decoration: BoxDecoration( 
              color:Colors.grey, 
              
            ),
            child: Image(image: AssetImage("assets/nep learn.png")),
          )
        ],
      ),
    );
  }
}
