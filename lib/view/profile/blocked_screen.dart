import 'package:flutter/material.dart';
import 'package:lms_mobile/view/profile/setting_screen.dart';

class BlockedScreen extends StatelessWidget {
  const BlockedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 1,),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           SizedBox(height: 30,),
            // Icon(Icons.arrow_back,color: Colors.indigo,size: 30,),
            IconButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (_)=>SettingScreen()));
            }, icon: Icon(Icons.arrow_back,color: Colors.indigo,size: 30,)),
            Center(child: Text("Blocked Accounts",style: TextStyle(color: Colors.black,fontSize: 27,fontWeight: FontWeight.w500),)),
            SizedBox(height:25,),
        ],
      ),
    );
  }
}