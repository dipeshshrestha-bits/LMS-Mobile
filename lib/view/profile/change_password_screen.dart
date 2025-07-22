import 'package:flutter/material.dart';
import 'package:lms_mobile/view/profile/setting_screen.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 1,
      ),

       body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30,),
            // Icon(Icons.arrow_back,color: Colors.indigo,size: 30,),
            IconButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (_)=>SettingScreen()));
            }, icon: Icon(Icons.arrow_back,color: Colors.indigo,size: 30,)),
            Center(child: Text("Change Password",style: TextStyle(color: Colors.indigo,fontSize: 27,fontWeight: FontWeight.w500),)),
            SizedBox(height:25,),
            
            Padding(
              padding: const EdgeInsets.only(left: 17),
              child: Text("Current Password",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w500),),
            ),
            Padding(
              padding: const EdgeInsets.only(left:15,top: 5,right: 15),
              child: Container(
                height: 55,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  border: Border.all(width: 0.2),
                  borderRadius: BorderRadius.circular(10)
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    labelText: "Current Password",hintStyle: TextStyle(
                      color: Colors.black87,
                      fontSize: 20
                    )
                  ),
                ),
              ),
            ),
            SizedBox(height:20,),
        
        
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text("New Password",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w500),),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5,right: 15,left: 15),
              child: Container(
                height: 55,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  border: Border.all(width: 0.2),
                  borderRadius: BorderRadius.circular(10)
                ),
                child: TextFormField(
                  decoration: InputDecoration(   
                    border: InputBorder.none,
                    labelText: "New Password",hintStyle: TextStyle(
                      color: Colors.black87,
                      fontSize: 20
                    )
                  ),
                ),
              ),
            ),
             SizedBox(height:20,),
        
        
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text("Re-type New Password",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w500),),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5,right: 15,left: 15),
              child: Container(
                height: 55,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  border: Border.all(width: 0.2),
                  borderRadius: BorderRadius.circular(10)
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    labelText: "Re-type New Password",hintStyle: TextStyle(
                      color: Colors.black87,
                      fontSize: 20
                    )
                  ),
                ),
              ),
            ),
             SizedBox(height:300,),
             Center(
               child: InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_)=>SettingScreen()));
                },
                 child: Container(
                  height: 50,
                  width: 170,
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: Center(child: Text("Save Changes",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w500),)),
                 ),
               ),
             )
          ],
        ),
      ),
    );
  }
}