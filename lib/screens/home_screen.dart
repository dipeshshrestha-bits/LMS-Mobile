import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/all_courses_screens/all_courses_screen.dart';
import 'package:lms_mobile/view/demand/demand_courses_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  final String facebookUrl = "https://www.facebook.com/";
  final String instagramUrl = "https://www.instagram.com/";
  final String playStoreUrl =
      "https://play.google.com/store/apps/details?id=com.neptechpal.loksewatayari";
  //facebook launch huna ko lagi

  void _launchfacebook() async {
    final Uri url = Uri.parse(facebookUrl);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw "Couldn't lauch $url";
    }
  }

  //instagram launch huna ko lagi

  void _launcinstagram() async {
    final Uri url = Uri.parse(instagramUrl);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw "Couldn't launch $url";
    }
  }

  //neptech company
  final String nepTechUrl = "https://www.neptechpal.com.np/";
  void _launcgNeptech() async {
    final Uri url = Uri.parse(nepTechUrl);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw "Couldn't launch $url";
    }
  }

  //loksewa company
  void _lauchApp() async {
    final Uri url = Uri.parse(playStoreUrl);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw "Couldn't launch $url";
    }
  }

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map> categories = [
      {'title': "App Development", 'subtitle': "16 courses"},
      {'title': "Digital Marketing", 'subtitle': "8 courses"},
      {'title': "Graphic Designing", 'subtitle': "16 courses"},
      {'title': "Web Developmemt", 'subtitle': "16 courses"},
      {'title': "DJango", 'subtitle': "16 courses"},
    ];

    List<Map> demand = [
      {
        'image': "assets/books.png",
        'title': "App development demo classes-Zoom course 2083",
        'subtitle': "Bibek Acharya",
        'payment': "Free",
      },

      {
        'image': "assets/career.png",
        'title': "Graphic Designing  classes-(Basic to Advanced)",
        'subtitle': "Dipesh Shrestha",
        'payment': "\$300",
      },

      {
        'image': "assets/career.png",
        'title': "Django classes-Zoom course 2083",
        'subtitle': "Bibek Acharya",
        'payment': "Free",
      },
    ];
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white24),
      drawer: Drawer(
        child: Container(
          color: Colors.white,
          child: ListView(
            padding: EdgeInsets.all(0),
            children: <Widget>[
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
                    onPressed: _launchfacebook,
                    icon: Icon(Icons.facebook),
                  ),
                  IconButton(
                    onPressed: _launcinstagram,
                    icon: Icon(FontAwesomeIcons.instagram),
                  ),
                  IconButton(
                    onPressed: (_launcgNeptech),
                    icon: Icon(FontAwesomeIcons.globe),
                  ),
                ],
              ),
              Divider(),
              ListTile(leading: Icon(Icons.info), title: Text("FAQs")),
              Divider(),
              ListTile(
                leading: Icon(Icons.edit),
                title: Text("Blogs"),
                onTap: () {},
              ),
              Divider(),
              ListTile(
                leading: Icon(FontAwesomeIcons.whatsapp),
                title: Text("Chat with us"),
              ),
              Divider(),
              ListTile(
                leading: Container(
                  height: 30,
                  width: 30,

                  child: Image(image: AssetImage("assets/playstore.png")),
                ),
                title: Text("Rate us"),
                onTap: _lauchApp,
                trailing: Icon(Icons.arrow_forward),
              ),
            ],
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),

            Row(
              children: [
                SizedBox(width: 10),
                CircleAvatar(radius: 25, backgroundColor: Colors.black),
                SizedBox(width: 10),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome,",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 21,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                    Text(
                      "Dipesh Shrestha",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 21,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                  ],
                ),

                SizedBox(width: 75),
                CircleAvatar(
                  radius: 15,
                  // backgroundColor: Colors.blue,
                  child: Icon(Icons.share, color: Colors.indigo),
                ),
                SizedBox(width: 15),

                CircleAvatar(
                  radius: 15,
                  // backgroundColor: Colors.blue,
                  child: Icon(Icons.notifications, color: Colors.indigo),
                ),
              ],
            ),
            SizedBox(height: 25),

            CarouselSlider(
              items: [
                Image.asset('assets/books.png'),
                Image.asset('assets/career.png'),
                Image.asset('assets/login.png'),
                Image.asset('assets/liveclasses.png'),
                Image.asset('assets/neplearn.png'),
              ],
              options: CarouselOptions(
                height: 200,
                autoPlay: true,
                enlargeCenterPage: true,
              ),
            ),
            SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SizedBox(width: 15),
                    Icon(Icons.category, color: Colors.green),
                    SizedBox(width: 10),
                    Text(
                      "All Categories",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => AllCoursesScreen()),
                      );
                    },
                    child: Icon(Icons.arrow_forward_ios, color: Colors.blue),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),

            SizedBox(
              height: 120,
              child: ListView.builder(
                itemCount: categories.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 100,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.black,

                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            categories[index]['title'],
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.book, color: Colors.white, size: 20),
                              Text(
                                categories[index]['subtitle'],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SizedBox(width: 15),
                    InkWell(
                      child: Icon(Icons.library_books, color: Colors.green),
                    ),
                    SizedBox(width: 10),
                    Text(
                      "In Demand Courses",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => CourseScreen()),
                      );
                    },
                    child: Icon(Icons.arrow_forward_ios, color: Colors.blue),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            SizedBox(
              height: 280,
              child: ListView.builder(
                itemCount: demand.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(15),
                    child: Container(
                      height: 100,
                      width: 200,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 120,
                            width: 200,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(demand[index]['image']),
                              ),
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),

                          Text(
                            demand[index]['title'],
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            "by ${demand[index]['subtitle']}",
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 13,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          Text(
                            demand[index]['payment'],
                            style: TextStyle(
                              color: Colors.indigoAccent,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SizedBox(width: 15),
                    Icon(Icons.recent_actors, color: Colors.green),
                    SizedBox(width: 10),
                    Text(
                      "Recently Added",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: Icon(Icons.arrow_forward_ios, color: Colors.blue),
                ),
              ],
            ),
            SizedBox(height: 20),

            SizedBox(
              height: 250,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: Recently.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Container(
                      height: 300,
                      width: 200,

                      child: Column(
                        children: [
                          Container(
                            height: 120,
                            width: 300,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Colors.grey[200],
                            ),
                            child: Image.asset(Recently[index]['image']),
                          ),

                          Text(
                            Recently[index]['title'],
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            Recently[index]['subtitle'],
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

List<Map> Recently = [
  {
    'image': "assets/books.png",
    'title': "Fronted Development with Python",
    'subtitle': "Learning with best developer from pokhara ",
  },
  {
    'image': "assets/career.png",
    'title': "Backend Development with Python",
    'subtitle': "Learning with best developer from pokhara ",
  },
  {
    'image': "assets/login.png",
    'title': "Cyber Security Courses",
    'subtitle': "Learning with best developer from pokhara ",
  },
  {
    'image': "assets/google.png",
    'title': "Mern Stack Development",
    'subtitle': "Learning with best developer from pokhara ",
  },
];
