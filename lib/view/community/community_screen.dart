import 'package:flutter/material.dart';
import 'package:lms_mobile/core/constant/app_color.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primary,
        title: Text(
          "Community",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          tabs: [Tab(text: 'All'), Tab(text: 'Mine'), Tab(text: 'Trending')],
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: [
          Expanded(
            child: Column(
              children: [
                SizedBox(height: 20,),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Container(
                    height: 62,
                    width: 370,
      
                    child: Expanded(
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.white,
                            child: Image(image: AssetImage("assets/demo.png"),fit: BoxFit.contain,),
                          ),
                          SizedBox(width: 5,),
                          Container(
                            width: 200,
                            child: TextFormField(
                              decoration: InputDecoration(
                                border: InputBorder.none,
      
                                // icon: Icon(Icons.search),
                                label: Text(
                                  'Lets share whats going..',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ),
      
                          Container(
                            height: 40,
                            width: 120,
                            decoration: BoxDecoration(
                              color: AppColor.primary,
                              borderRadius: BorderRadius.circular(12)
                            ),
                            child: Center(child: Text("Create Post",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w500),)),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20,),
      
      
                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: 2,
                    itemBuilder: (context,index){
                    return Container(
                      height: 342,
                      width: 353,
                      decoration: BoxDecoration(
                        border: Border.all(width: 0.8,color: Colors.black.withOpacity(0.25)),
                        borderRadius: BorderRadius.circular(12)
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 80,
                            width:122 ,
                            child: Row(
                             
                              children: [
                                CircleAvatar(
                                  radius: 20,
                                  child: Image(image: AssetImage("assets/demo.png"),fit: BoxFit.fill,),
                                  
                                ),
                            
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:CrossAxisAlignment.start ,
                                    children: [
                                      Text("LMS Academy",style: TextStyle(color: Colors.black,fontSize:18,fontWeight: FontWeight.w500 ),),
                                      Text("2 hours ago",style: TextStyle(color: Colors.black.withOpacity(0.25),fontSize:15,fontWeight: FontWeight.w300 ),),
                                    ],
                                  ),
                                )
                            
                              ],
                            ),
                          ),
                          SizedBox(height: 10,),
                          Text("# Study Materials",style: TextStyle(color: Colors.black,fontSize:18,fontWeight: FontWeight.w400 ),),
                    
                          Container(
                            height: 218,
                            width: 326,
                            child: Image.asset("assets/community/community1.png",fit: BoxFit.cover,),
                          )
                          
                    
                        ],
                      ),
                    );
                          }
                  ),
                )
              ],
            ),
          ),
      
          Container(child: const Text("Mine")),
          Container(child: const Text("Trending")),
        ],
      ),
    );
  }
}
