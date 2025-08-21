import 'package:flutter/material.dart';
import 'package:lms_mobile/core/constant/app_color.dart';
import 'package:lms_mobile/model/course/course.dart';
import 'package:lms_mobile/view_model/auth_view_model.dart';
import 'package:lms_mobile/view_model/course/course_view_model.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  
 

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
  }
  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<AuthProvider>(context);
    final userName = userProvider.user?.name;
    final courseViewModel = Provider.of<CourseViewModel>(context);

WidgetsBinding.instance.addPostFrameCallback((_){
  if(!courseViewModel.isLoading && courseViewModel.courses.isEmpty){
    context.read<CourseViewModel>().getCoursesByCategory("your-category-slung");
  }

  });
    
   

  
    return Scaffold(
      appBar: AppBar(toolbarHeight: 1),
      body: CustomScrollView(
        slivers: [
          // Blue header section
          SliverToBoxAdapter(
            child: Stack(
              children: [
                Container(
                  height: 260,
                  width: double.maxFinite,
                  color: AppColor.primary,
                ),
                Column(
                  children: [
                    const SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Container(
                        height: 60,
                        width: 370,
                        child: Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    """Welcome, ${userName}""",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(width: 50),
                                  Icon(
                                    Icons.notifications,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                              Text(
                                "Upgrade your skill for better future",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 51,
                      width: 340,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextFormField(
                        decoration: const InputDecoration(
                          icon: Icon(Icons.search, color: Colors.black),
                          label: Text(
                            "Search courses.....",
                            style: TextStyle(color: Colors.black87),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Padding(
                      padding: EdgeInsets.only(right: 130),
                      child: Text(
                        "Continue Learning",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Container(
                        height: 92,
                        width: 352,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 10),
                            Container(
                              height: 84,
                              width: 78,
                              color: Colors.black,
                              child: Image.asset(
                                "assets/demo.png",
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 10),
                                  const Text(
                                    "Design",
                                    style: TextStyle(
                                      color: Color(0xff1E3A8A),
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const Text(
                                    "Creative Design Basic",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: const [
                                      Icon(
                                        Icons.lock_clock,
                                        color: Colors.black87,
                                        size: 20,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        "45 min",
                                        style: TextStyle(color: Colors.black54),
                                      ),
                                      SizedBox(width: 20),
                                      Icon(
                                        Icons.video_camera_back,
                                        color: Colors.black87,
                                        size: 20,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        "26 Classes",
                                        style: TextStyle(color: Colors.black54),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ],
            ),
          ),

          // Courses section
          SliverPadding(
            padding: const EdgeInsets.only(bottom: 40),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Text(
                    "Courses",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 20,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                    child: Container(
                      height: 50,
                      width: double.infinity,
                      child: TabBar(
                        controller: tabController,
                        isScrollable: false,
                        labelPadding: const EdgeInsets.symmetric(
                          horizontal: 10,
                        ),
                        tabs: const [
                          Tab(
                            child: Text(
                              "All",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Tab(
                            child: Text(
                              "Trending",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Tab(
                            child: Text(
                              "Top Rated",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Tab(
                            child: Text(
                              "Newly Added",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Consumer<CourseViewModel>(
                  builder: (context, courseViewModel, child) {
                    return SizedBox(
                      height: 240,
                      child: TabBarView(
                        controller: tabController,
                        children: [
                          ListView.builder(
                            itemCount: courseViewModel.courses.length,
                            itemBuilder: (context, index) {
                              Courses course = courseViewModel.courses[index];
                              return Padding(
                                padding: const EdgeInsets.only(
                                  top: 10,
                                  left: 10,
                                  right: 10,
                                ),
                                child: Container(
                                  height: 120,
                                  width: 400,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      width: 0.25,
                                      color: Colors.blue,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      SizedBox(width: 10),
                                      Container(
                                        height: 150,
                                        width: 130,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Image.network(
                                          course.thumbnail!,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Expanded(
                                        flex: 3,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              course.title ?? "title",
                                              style: TextStyle(
                                                color: AppColor.primary,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Flexible(
                                              child: Text(
                                                "Complete Blender Creator: Learn 3D Modelling for Beginners",
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                           
                                            Text(
                                              "Rs ${course.price}",
                                              style: TextStyle(
                                                color: AppColor.primary,
                                              ),
                                            ),
                                            Row(
                                              children: const [
                                                Icon(
                                                  Icons.lock_clock,
                                                  color: Colors.black87,
                                                  size: 20,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "45 min",
                                                  style: TextStyle(
                                                    color: Colors.black54,
                                                  ),
                                                ),
                                                SizedBox(width: 20),
                                                Icon(
                                                  Icons.video_camera_back,
                                                  color: Colors.black87,
                                                  size: 20,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "26 Classes",
                                                  style: TextStyle(
                                                    color: Colors.black54,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          Container(child: const Text("Trending Content")),
                          Container(child: const Text("Top Rated Content")),
                          Container(child: const Text("Newly Added Content")),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "All Packages",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "See All",
                        style: TextStyle(
                          color: Colors.black.withOpacity(1),
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 180,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Container(
                          height: 180,
                          width: 300,
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 0.25,
                              color: Colors.black87,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                "Fundamental of HTML & CSS",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 10),
                              Container(
                                height: 65,
                                width: 289,
                                child: Row(
                                  children: [
                                    Container(
                                      height: 65,
                                      width: 80,
                                      child: Image.asset(
                                        "assets/demo.png",
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    Flexible(
                                      child: Text(
                                        "Fundamental of HTML & CSS from Strach",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 10),
                              Container(
                                height: 65,
                                width: 289,
                                child: Row(
                                  children: [
                                    Container(
                                      height: 65,
                                      width: 80,
                                      child: Image.asset(
                                        "assets/demo.png",
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    Flexible(
                                      child: Text(
                                        "Fundamental of HTML & CSS from Strach",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 15),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Courseflix",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "See All",
                        style: TextStyle(
                          color: Colors.black.withOpacity(1),
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Container(
                      height: 320,
                      width: 250,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 5),
                          Image.asset("assets/demo.png", fit: BoxFit.fitHeight),
                          SizedBox(height: 5),
                          SizedBox(width: 10),

                          // ✅ Fixed: Removed Flexible here
                          Text(
                            "Build Beautiful Websites from Scratch",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            "by Dipesh Shrestha",
                            style: TextStyle(
                              color: Colors.black.withOpacity(0.55),
                              fontWeight: FontWeight.w300,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            "Rs. 2000",
                            style: TextStyle(
                              color: AppColor.primary,
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
