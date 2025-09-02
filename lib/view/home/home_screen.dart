import 'package:flutter/material.dart';
import 'package:lms_mobile/core/constant/app_color.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';
import 'package:lms_mobile/view_model/auth_view_model.dart';
import 'package:lms_mobile/view_model/course/course_list_view_model.dart';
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

    // Fetch courses after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final courseVM = context.read<CourseListViewModel>();
      if (!courseVM.loading && courseVM.courses.isEmpty) {
        courseVM.fetchAllCourses();
      }
    });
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
    final courseVM = Provider.of<CourseListViewModel>(context);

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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "Welcome, ${userName ?? 'User'}",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 50),
                                const Icon(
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
                    const SizedBox(height: 10),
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
                        labelPadding: const EdgeInsets.symmetric(horizontal: 10),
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

                // TabBarView
                Consumer<CourseListViewModel>(
                  builder: (context, courseVM, child) {
                    return SizedBox(
                      height: 240,
                      child: TabBarView(
                        controller: tabController,
                        children: [
                          // ALL courses tab
                          courseVM.loading
                              ? const Center(child: CircularProgressIndicator())
                              : courseVM.error != null
                                  ? Center(
                                      child: Text(courseVM.error!),
                                    )
                                  : ListView.builder(
                                      scrollDirection: Axis.vertical,
                                      itemCount: courseVM.courses.length,
                                      itemBuilder: (context, index) {
                                        final course = courseVM.courses[index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 5),
                                          child: Container(
                                            height: 120,
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: Border.all(
                                                  width: 0.25, color: Colors.blue),
                                            ),
                                            child: Row(
                                              children: [
                                                const SizedBox(width: 10),
                                                Container(
                                                  height: 100,
                                                  width: 100,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(12),
                                                  ),
                                                  child: course.thumbnail != null
                                                      ? Image.network(
                                                          course.thumbnail!,
                                                          fit: BoxFit.cover,
                                                        )
                                                      : Image.asset(
                                                          "assets/demo.png",
                                                          fit: BoxFit.cover,
                                                        ),
                                                ),
                                                const SizedBox(width: 10),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.center,
                                                    children: [
                                                      Text(
                                                        course.title ?? "No Title",
                                                        style: TextStyle(
                                                          color: AppColor.primary,
                                                          fontSize: 15,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 5),
                                                      Text(
                                                        "Rs ${course.price ?? '0'}",
                                                        style: TextStyle(
                                                          color: AppColor.primary,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 5),
                                                      Row(
                                                        children: const [
                                                          Icon(
                                                            Icons.lock_clock,
                                                            color: Colors.black87,
                                                            size: 16,
                                                          ),
                                                          SizedBox(width: 5),
                                                          Text(
                                                            "45 min",
                                                            style: TextStyle(
                                                              color: Colors.black54,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                          SizedBox(width: 20),
                                                          Icon(
                                                            Icons.video_camera_back,
                                                            color: Colors.black87,
                                                            size: 16,
                                                          ),
                                                          SizedBox(width: 5),
                                                          Text(
                                                            "26 Classes",
                                                            style: TextStyle(
                                                              color: Colors.black54,
                                                              fontSize: 12,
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
                          // Other tabs remain the same
                          const Center(child: Text("Trending Content")),
                          const Center(child: Text("Top Rated Content")),
                          const Center(child: Text("Newly Added Content")),
                        ],
                      ),
                    );
                  },
                ),

                // Everything below tabs remains unchanged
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
                                width: 0.25, color: Colors.black87),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              const Text(
                                "Fundamental of HTML & CSS",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 10),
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
                                    const SizedBox(width: 5),
                                    const Flexible(
                                      child: Text(
                                        "Fundamental of HTML & CSS from Scratch",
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
                              const SizedBox(height: 10),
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
                                    const SizedBox(width: 5),
                                    const Flexible(
                                      child: Text(
                                        "Fundamental of HTML & CSS from Scratch",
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

                const SizedBox(height: 15),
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
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Container(
                      height: 330,
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 5),
                          Image.asset("assets/demo.png", fit: BoxFit.cover),
                          const SizedBox(height: 5),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              "Build Beautiful Websites from Scratch",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontSize: 18,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              "by Dipesh Shrestha",
                              style: TextStyle(
                                color: Colors.black54,
                                fontWeight: FontWeight.w300,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              "Rs. 2000",
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                              ),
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
