import 'package:flutter/material.dart';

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
    return Scaffold(
      appBar: AppBar(toolbarHeight: 1),
      body: CustomScrollView(
        slivers: [
          // Blue header section
          SliverToBoxAdapter(
            child: Stack(
              children: [
                Container(
                  height: 300,
                  width: double.maxFinite,
                  color: const Color(0xff1E3A8A),
                ),
                Column(
                  children: [
                    const SizedBox(height: 30),
                    Container(
                      height: 50,
                      width: 370,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Text(
                                  "Welcome,Dipesh Shrestha",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(width: 85, height: 20),
                                Icon(Icons.notifications, color: Colors.white),
                              ],
                            ),
                            const Text(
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
                    const SizedBox(height: 20),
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
                    const SizedBox(height: 25),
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
                    const SizedBox(height: 30),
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
            padding: const EdgeInsets.only(bottom: 20),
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
                SizedBox(
                  height: 220,
                  child: TabBarView(
                    controller: tabController,
                    children: [
                      ListView.builder(
                        itemCount: 4,
                        // physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 10, left: 10),
                            child: Container(
                              height: 100,
                              width: 400,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  width: 0.25,
                                  color: Colors.black,
                                ),
                              ),
                              child: Row(
                                children: [
                                  const SizedBox(width: 10),
                                  Container(
                                    height: 100,
                                    width: 130,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Image.asset(
                                      "assets/demo.png",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Design",
                                        style: TextStyle(
                                          color: Color(0xff1E3A8A),
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          "Complete Blender Creator Dipesh",
                                          style: TextStyle(
                                            color: Color(0xff1E3A8A),
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          softWrap: true,
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      SizedBox(height: 30),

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
                ),

                // All Packages section
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      const Text(
                        "All Packages",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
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
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
