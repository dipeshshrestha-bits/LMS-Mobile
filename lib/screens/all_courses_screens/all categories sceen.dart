import 'package:flutter/material.dart';

class AllCatgoriesScreen extends StatefulWidget {
  final int categoryId;
  final String? categoryTitle;
  final String subtitle;
  
  const AllCatgoriesScreen({
    super.key,
    required this.categoryId,
    required this.categoryTitle,
    required this.subtitle,
  });

  @override
  State<AllCatgoriesScreen> createState() => _AllCatgoriesScreenState();
}

class _AllCatgoriesScreenState extends State<AllCatgoriesScreen> 
    with SingleTickerProviderStateMixin {
  
  // Controller for managing tabs
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    // Create tab controller with 3 tabs
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    // Clean up the controller when done
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Courses for ${widget.categoryTitle}",
          style: TextStyle(
            color: Colors.indigoAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
        // Add TabBar below the app bar title
        bottom: TabBar(
          controller: tabController,
          labelColor: Colors.indigoAccent,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.indigoAccent,
          tabs: [
            Tab(
              icon: Icon(Icons.list),
              text: "All Courses",
            ),
            Tab(
              icon: Icon(Icons.star),
              text: "Popular",
            ),
            Tab(
              icon: Icon(Icons.new_releases),
              text: "New",
            ),
          ],
        ),
      ),
      
      
      body: TabBarView(
        controller: tabController,
        children: [
          // Tab 1: All Courses
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.list, size: 64, color: Colors.indigoAccent),
                SizedBox(height: 16),
                Text(
                  "All Courses",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text("Category ID: ${widget.categoryId}"),
                Text("Subtitle: ${widget.subtitle}"),
              ],
            ),
          ),
          
          // Tab 2: Popular Courses
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, size: 64, color: Colors.orange),
                SizedBox(height: 16),
                Text(
                  "Popular Courses",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text("Most popular courses in ${widget.categoryTitle}"),
              ],
            ),
          ),
          
          // Tab 3: New Courses
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.new_releases, size: 64, color: Colors.green),
                SizedBox(height: 16),
                Text(
                  "New Courses",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text("Latest courses in ${widget.categoryTitle}"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}