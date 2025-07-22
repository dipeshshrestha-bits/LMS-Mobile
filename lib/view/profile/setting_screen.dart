import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.indigo,

        title: Text("Settings", style: TextStyle(color: Colors.white)),
      ),
      body: Column( 
        children: [ 
          ListView( 
             
          )
        ],
      ),
    );
  }
}
