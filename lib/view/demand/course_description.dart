import 'package:flutter/material.dart';
import 'package:lms_mobile/view/demand/video_player.dart';

class CourseDescription extends StatelessWidget {
  const CourseDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.arrow_back, size: 30),
                      SizedBox(width: 20),
                      Text(
                        "Course Description",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                    ],
                  ),
                  Icon(Icons.favorite_border, color: Colors.indigo, size: 30),
                ],
              ),

              SizedBox(height: 20),

              Container(
                height: 270,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/demo1.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              SizedBox(height: 20),

            
              Text(
                "Nayab Subba",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 20),

              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder:(_)=>MyVideoPlayerScreen()));
                },
                child: Container(
                  height: 50,
                  width: 150,
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.slow_motion_video_rounded, color: Colors.white),
                      SizedBox(width: 10),
                      Text(
                        "Play Video",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              TabBar(
                labelColor: Colors.indigo,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.indigo,
                tabs: [
                  Tab(text: "Course Content"),
                  Tab(text: "Overview"),
                  Tab(text: "Details"),
                ],
              ),

              Expanded(
                child: TabBarView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "This is the course overview. You can put description here.",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "This is the course overview. You can put description here.",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),

                    // Tab 2 content
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Detailed course content goes here.",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ), 
              Row(  
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [ 
                  Container( 
                    height: 50,
                    width: 100,
                    decoration: BoxDecoration(  
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.indigo
                    ),
                    child: Center(child: Text("Enroll Now",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 17),)),
                  ), 
                     Container( 
                    height: 50,
                    width: 100,
                    decoration: BoxDecoration(  
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.indigo)
                    ),
                    child: Center(child: Text("Add to Cart Now",style: TextStyle(color: Colors.indigo,fontWeight: FontWeight.bold,fontSize: 17),)),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
