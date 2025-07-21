import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 1),
      body: Column(
        children: [
          Container( 
            height: 250,
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: Colors.indigo 
            ), 
            child:Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
              child: Column( 
                children: [ 
                  Row( 
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [ 
                      Row(
                        children: [
                          Icon(Icons.person,color: Colors.white,size: 25,), 
                          SizedBox(width: 5,),
                          Text("Profile",style: TextStyle(color: Colors.white,fontSize: 20),),
                        ],
                      ), 
                      Icon(Icons.edit,color: Colors.white ,size: 25,)
                    ],
              
                  ), 
                Padding(
                  padding: const EdgeInsets.only(top: 50),
                  child: Container( 
                    height: 130,
                    width: 130,
                    decoration: BoxDecoration( 
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Image(image: AssetImage("assets/books.png"),fit: BoxFit.cover,),
                  ),
                )
                ],
              ),
            ),
          ), 
          
          
        ],
      ),
    );
  }
}
