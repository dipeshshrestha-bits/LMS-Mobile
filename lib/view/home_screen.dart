import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:lms_mobile/model/auth/login_response.dart';
import 'package:lms_mobile/view/all_courses_screens/all%20categories%20sceen.dart';
// import 'package:lms_mobile/screens/all_courses_screens/all_categories_sceen.dart';
import 'package:lms_mobile/view/all_courses_screens/all_courses_screen.dart';
import 'package:lms_mobile/view/welcome_name.dart';
import 'package:lms_mobile/view/demand/demand_courses_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'dart:convert';

// Models
class Category {
  final int id;
  final String title;
  final Color color;
  final String subtitle;
  final String? imageUrl;

  Category({
    required this.id,
    required this.title,
    required this.color,
    required this.subtitle,
    this.imageUrl,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      title: json['title'],
      color: Color(json['color'] ?? 0xFF000000),
      subtitle: json['subtitle'],
      imageUrl: json['imageUrl'],
    );
  }
}

class Course {
  final int id;
  final String title;
  final String subtitle;
  final String payment;
  final String image;
  final String? instructor;
  final double? rating;
  final int? studentsCount;
  final bool isFree;

  Course({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.payment,
    required this.image,
    this.instructor,
    this.rating,
    this.studentsCount,
    required this.isFree,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      payment: json['payment'],
      image: json['image'],
      instructor: json['instructor'],
      rating: json['rating']?.toDouble(),
      studentsCount: json['studentsCount'],
      isFree: json['isFree'] ?? false,
    );
  }
}
//user profile
class UserProfile {
  final String name;
  final String? avatar;
  final String? email;

  UserProfile({required this.name, this.avatar, this.email});

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'],
      avatar: json['avatar'],
      email: json['email'],
    );
  }
}

class CarouselItem {
  final String image;
  final String? title;
  final String? description;
  final String? actionUrl;

  CarouselItem({
    required this.image,
    this.title,
    this.description,
    this.actionUrl,
  });

  factory CarouselItem.fromJson(Map<String, dynamic> json) {
    return CarouselItem(
      image: json['image'],
      title: json['title'],
      description: json['description'],
      actionUrl: json['actionUrl'],
    );
  }
}

// Services
class ApiService {
  // Simulate API calls with Future.delayed
  static Future<List<Category>> fetchCategories() async {
    await Future.delayed(Duration(seconds: 1));
    return [
      Category(
        id: 1,
        title: "Technology",
        color: Colors.blue,
        subtitle: "12 courses",
      ),
      Category(
        id: 2,
        title: "Science",
        color: Colors.green,
        subtitle: "10 courses",
      ),
      Category(
        id: 3,
        title: "Art",
        color: Colors.purple,
        subtitle: "8 courses",
      ),
      Category(
        id: 4,
        title: "Business",
        color: Colors.orange,
        subtitle: "15 courses",
      ),
      Category(
        id: 5,
        title: "Languages",
        color: Colors.red,
        subtitle: "6 courses",
      ),
    ];
  }

  static Future<List<Course>> fetchDemandCourses() async {
    await Future.delayed(Duration(seconds: 1));
    return [
      Course(
        id: 1,
        title: "App development demo classes-Zoom course 2083",
        subtitle: "Bibek Acharya",
        payment: "Free",
        image: "assets/books.png",
        instructor: "Bibek Acharya",
        rating: 4.5,
        studentsCount: 1200,
        isFree: true,
      ),
      Course(
        id: 2,
        title: "Graphic Designing classes-(Basic to Advanced)",
        subtitle: "Dipesh Shrestha",
        payment: "\$300",
        image: "assets/career.png",
        instructor: "Dipesh Shrestha",
        rating: 4.8,
        studentsCount: 850,
        isFree: false,
      ),
      Course(
        id: 3,
        title: "Django classes-Zoom course 2083",
        subtitle: "Bibek Acharya",
        payment: "Free",
        image: "assets/career.png",
        instructor: "Bibek Acharya",
        rating: 4.3,
        studentsCount: 950,
        isFree: true,
      ),
    ];
  }

  static Future<List<Course>> fetchRecentCourses() async {
    await Future.delayed(Duration(seconds: 1));
    return [
      Course(
        id: 4,
        title: "Frontend Development with Python",
        subtitle: "Learning with best developer from Pokhara",
        payment: "\$250",
        image: "assets/books.png",
        rating: 4.6,
        studentsCount: 600,
        isFree: false,
      ),
      Course(
        id: 5,
        title: "Backend Development with Python",
        subtitle: "Learning with best developer from Pokhara",
        payment: "\$350",
        image: "assets/career.png",
        rating: 4.7,
        studentsCount: 750,
        isFree: false,
      ),
      Course(
        id: 6,
        title: "Cyber Security Courses",
        subtitle: "Learning with best developer from Pokhara",
        payment: "\$400",
        image: "assets/login.png",
        rating: 4.9,
        studentsCount: 400,
        isFree: false,
      ),
      Course(
        id: 7,
        title: "MERN Stack Development",
        subtitle: "Learning with best developer from Pokhara",
        payment: "\$500",
        image: "assets/google.png",
        rating: 4.8,
        studentsCount: 1100,
        isFree: false,
      ),
    ];
  }

  static Future<List<CarouselItem>> fetchCarouselItems() async {
    await Future.delayed(Duration(milliseconds: 500));
    return [
      CarouselItem(
        image: "assets/books.png",
        title: "New Course Alert",
        description: "Discover amazing courses",
      ),
      CarouselItem(
        image: "assets/career.png",
        title: "Career Boost",
        description: "Advance your career",
      ),
      CarouselItem(
        image: "assets/login.png",
        title: "Special Offer",
        description: "Limited time discount",
      ),
      CarouselItem(
        image: "assets/liveclasses.png",
        title: "Live Classes",
        description: "Join live sessions",
      ),
      CarouselItem(
        image: "assets/neplearn.png",
        title: "NepLearn",
        description: "Your learning partner",
      ),
    ];
  }

  static Future<UserProfile?> fetchUserProfile() async {
    // Simulate delay
    await Future.delayed(Duration(milliseconds: 300));

    // Try to get user JSON from SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    final userString = prefs.getString('user');
    if (userString != null) {
      try {
        final Map<String, dynamic> userMap = jsonDecode(userString);
        return UserProfile.fromJson(userMap);
      } catch (e) {
        // parsing error
        return null;
      }
    }

    // Return null or default if no user found
    return null;
  }
}

Future<void> saveUserName(String name) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('username', name);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final String facebookUrl = "https://www.facebook.com/";
  final String instagramUrl = "https://www.instagram.com/";
  final String playStoreUrl =
      "https://play.google.com/store/apps/details?id=com.neptechpal.loksewatayari";
  final String nepTechUrl = "https://www.neptechpal.com.np/";

  // State variables
  List<Category> categories = [];
  List<Course> demandCourses = [];
  List<Course> recentCourses = [];
  List<CarouselItem> carouselItems = [];
  UserProfile? userProfile;

  bool isLoadingCategories = true;
  bool isLoadingDemandCourses = true;
  bool isLoadingRecentCourses = true;
  bool isLoadingCarousel = true;
  bool isLoadingProfile = true;

  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      // Load all data concurrently
      // ignore: unused_local_variable
      final futures = await Future.wait([
        _loadCategories(),
        _loadDemandCourses(),
        _loadRecentCourses(),
        _loadCarouselItems(),
        _loadUserProfile(),
      ]);
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load data: $e";
      });
    }
  }

  Future<void> _loadCategories() async {
    try {
      final data = await ApiService.fetchCategories();
      if (mounted) {
        setState(() {
          categories = data;
          isLoadingCategories = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoadingCategories = false;
          errorMessage = "Failed to load categories";
        });
      }
    }
  }

  Future<void> _loadDemandCourses() async {
    try {
      final data = await ApiService.fetchDemandCourses();
      if (mounted) {
        setState(() {
          demandCourses = data;
          isLoadingDemandCourses = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoadingDemandCourses = false;
          errorMessage = "Failed to load demand courses";
        });
      }
    }
  }

  Future<void> _loadRecentCourses() async {
    try {
      final data = await ApiService.fetchRecentCourses();
      if (mounted) {
        setState(() {
          recentCourses = data;
          isLoadingRecentCourses = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoadingRecentCourses = false;
          errorMessage = "Failed to load recent courses";
        });
      }
    }
  }

  Future<void> _loadCarouselItems() async {
    try {
      final data = await ApiService.fetchCarouselItems();
      if (mounted) {
        setState(() {
          carouselItems = data;
          isLoadingCarousel = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoadingCarousel = false;
        });
      }
    }
  }

  Future<void> _loadUserProfile() async {
    try {
      final data = await ApiService.fetchUserProfile();
      if (mounted) {
        setState(() {
          userProfile = data;
          isLoadingProfile = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoadingProfile = false;
        });
      }
    }
  }

  Future<void> _refreshData() async {
    setState(() {
      isLoadingCategories = true;
      isLoadingDemandCourses = true;
      isLoadingRecentCourses = true;
      isLoadingCarousel = true;
      isLoadingProfile = true;
      errorMessage = null;
    });
    await _loadData();
  }

  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Couldn't launch $url")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (errorMessage != null) {
      return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white24,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.red),
              SizedBox(height: 16),
              Text(errorMessage!, style: TextStyle(fontSize: 16)),
              SizedBox(height: 16),
              ElevatedButton(onPressed: _refreshData, child: Text("Retry")),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white24),
      drawer: _buildDrawer(),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              const SizedBox(height: 20),
              _buildUserProfile(),
              const SizedBox(height: 25),
              _buildCarousel(),
              const SizedBox(height: 20),
              _buildCategoriesSection(),
              const SizedBox(height: 20),
              _buildDemandCoursesSection(),
              const SizedBox(height: 20),
              _buildRecentCoursesSection(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/neplearnlogo.png"),
                ),
              ),
              child: null,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () => _launchURL(facebookUrl),
                  icon: Icon(Icons.facebook),
                ),
                IconButton(
                  onPressed: () => _launchURL(instagramUrl),
                  icon: Icon(FontAwesomeIcons.instagram),
                ),
                IconButton(
                  onPressed: () => _launchURL(nepTechUrl),
                  icon: Icon(FontAwesomeIcons.globe),
                ),
              ],
            ),
            Divider(),
            ListTile(leading: Icon(Icons.info), title: Text("FAQs")),
            Divider(),
            ListTile(leading: Icon(Icons.edit), title: Text("Blogs")),
            Divider(),
            ListTile(
              leading: Icon(FontAwesomeIcons.whatsapp),
              title: Text("Chat with us"),
            ),
            Divider(),
            ListTile(
              leading: Image.asset(
                "assets/playstore.png",
                height: 30,
                width: 30,
              ),
              title: Text("Rate us"),
              trailing: Icon(Icons.arrow_forward),
              onTap: () => _launchURL(playStoreUrl),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserProfile() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          if (isLoadingProfile)
            CircleAvatar(radius: 25, backgroundColor: Colors.grey[300])
          else
            CircleAvatar(
              radius: 25,
              backgroundColor: Colors.black,
              backgroundImage:
                  userProfile?.avatar != null && userProfile!.avatar!.isNotEmpty
                      ? AssetImage(
                        userProfile!.avatar!,
                      )
                      : AssetImage(
                        "assets/profile.png",
                      ),
              child: null,
            ),
          const SizedBox(width: 10),
          WelcomeSection(
            isLoadingProfile: isLoadingProfile,
            userProfile: userProfile,
          ),

          Spacer(),
          CircleAvatar(
            child: Icon(Icons.share, color: Colors.indigo),
            radius: 15,
          ),
          const SizedBox(width: 10),
          CircleAvatar(
            child: Icon(Icons.notifications, color: Colors.indigo),
            radius: 15,
          ),
        ],
      ),
    );
  }

  Widget _buildCarousel() {
    if (isLoadingCarousel) {
      return Container(
        height: 200,
        margin: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (carouselItems.isEmpty) {
      return Container(
        height: 200,
        margin: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(child: Text("No carousel items available")),
      );
    }

    return CarouselSlider(
      items:
          carouselItems.map((item) {
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    Image.asset(
                      item.image,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    if (item.title != null || item.description != null)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withOpacity(0.8),
                                Colors.transparent,
                              ],
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (item.title != null)
                                Text(
                                  item.title!,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              if (item.description != null)
                                Text(
                                  item.description!,
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }).toList(),
      options: CarouselOptions(
        height: 200,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.8,
        autoPlayInterval: Duration(seconds: 3),
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Column(
      children: [
        _sectionHeader(
          title: "All Categories",
          icon: Icons.category,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AllCoursesScreen()),
            );
          },
        ),
        SizedBox(height: 10),
        SizedBox(
          height: 120,
          child:
              isLoadingCategories
                  ? _buildLoadingList()
                  : categories.isEmpty
                  ? Center(child: Text("No categories available"))
                  : ListView.builder(
                    itemCount: categories.length,
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return _buildCategoryCard(category);
                    },
                  ),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(Category category) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (_) => AllCatgoriesScreen(
                    categoryId: category.id,
                    categoryTitle: category.title,
                    subtitle: category.subtitle,
                  ),
            ),
          );
        },
        child: Container(
          width: 150,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [category.color, category.color.withOpacity(0.8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: category.color.withOpacity(0.3),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                category.title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.book, color: Colors.white, size: 20),
                  SizedBox(width: 5),
                  Text(
                    category.subtitle,
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDemandCoursesSection() {
    return Column(
      children: [
        _sectionHeader(
          title: "In Demand Courses",
          icon: Icons.library_books,
          onTap:
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CourseScreen()),
              ),
        ),
        SizedBox(height: 10),
        SizedBox(
          height: 300,
          child:
              isLoadingDemandCourses
                  ? _buildLoadingList()
                  : demandCourses.isEmpty
                  ? Center(child: Text("No demand courses available"))
                  : ListView.builder(
                    itemCount: demandCourses.length,
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    itemBuilder: (context, index) {
                      final course = demandCourses[index];
                      return _buildCourseCard(course);
                    },
                  ),
        ),
      ],
    );
  }

  Widget _buildRecentCoursesSection() {
    return Column(
      children: [
        _sectionHeader(title: "Recently Added", icon: Icons.recent_actors),
        SizedBox(height: 10),
        SizedBox(
          height: 290,
          child:
              isLoadingRecentCourses
                  ? _buildLoadingList()
                  : recentCourses.isEmpty
                  ? Center(child: Text("No recent courses available"))
                  : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: recentCourses.length,
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    itemBuilder: (context, index) {
                      final course = recentCourses[index];
                      return _buildCourseCard(course, showRating: true);
                    },
                  ),
        ),
      ],
    );
  }

  Widget _buildCourseCard(Course course, {bool showRating = false}) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        width: 210,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(course.image),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
              ),
              child: Stack(
                children: [
                  if (course.isFree)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "FREE",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  if (course.instructor != null)
                    Text(
                      "by ${course.instructor}",
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        course.payment,
                        style: TextStyle(
                          fontSize: 18,
                          color:
                              course.isFree
                                  ? Colors.green
                                  : Colors.indigoAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (showRating && course.rating != null)
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 16),
                            Text(
                              course.rating.toString(),
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                    ],
                  ),
                  if (course.studentsCount != null)
                    Text(
                      "${course.studentsCount} students",
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingList() {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 3,
      padding: EdgeInsets.symmetric(horizontal: 8),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: 150,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(child: CircularProgressIndicator()),
          ),
        );
      },
    );
  }

  Widget _sectionHeader({
    required String title,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.green),
              const SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ],
          ),
          if (onTap != null)
            InkWell(
              onTap: onTap,
              child: Icon(Icons.arrow_forward_ios, color: Colors.blue),
            ),
        ],
      ),
    );
  }
}
