import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  

  @override
  Widget build(BuildContext context) {
    List<Map> pages=[
      {
        'image':"assets/books.png"
      },
       {
        'image':"assets/career.png"
      },

       {
        'image':"assets/liveclasses.png"
      },

       {
        'image':"assets/login.png"
      },
      

    ];
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 1,
      ),

      body: Column(
        children: [
          SizedBox(height: 15,),
          Row(
            children: [
              SizedBox(width: 10,),
              CircleAvatar(
                radius: 25,
                backgroundColor: Colors.black,

              ),
              SizedBox(width: 10,),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  Text("Welcome,",style: TextStyle(color: Colors.black,fontSize: 25,fontWeight: FontWeight.w500,height: 1),),
                  Text("Dipesh Shrestha",style: TextStyle(color: Colors.black,fontSize: 25,fontWeight: FontWeight.w500,height: 1),),
                ],
              ),

              SizedBox(width: 40,),
              CircleAvatar(
                radius: 15,
                // backgroundColor: Colors.blue,
                child: Icon(Icons.share,color: Colors.indigo,),
              ),
              SizedBox(width: 15,),

              CircleAvatar(
                radius: 15,
                // backgroundColor: Colors.blue,
                child: Icon(Icons.notifications,color: Colors.indigo,),
              )

              
            ],
          ),

          Expanded(
            child: PageView.builder(
             itemCount: pages.length,
              // physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context,index){
                return Container(
                  color: Colors.black,
                  height: 50,
                  width: double.maxFinite,
                  child: Image.asset(pages[index]['image'],),


                );
              
            }),
          )
        ],
      ),
    );
  }
}