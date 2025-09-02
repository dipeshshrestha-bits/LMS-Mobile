import 'package:flutter/material.dart';
import 'package:lms_mobile/model/course/course_detail.dart';
import 'package:lms_mobile/repository/course/course_detail_repository.dart';
import 'package:url_launcher/url_launcher.dart';

class CourseDetailScreen extends StatefulWidget {
  final String courseSlug;

  const CourseDetailScreen({required this.courseSlug, super.key});

  @override
  _CourseDetailScreenState createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  late Future<Course> courseFuture;
  final CourseRepository courseRepository = CourseRepository();

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 5, vsync: this);
    courseFuture = courseRepository.getCourseDetail(widget.courseSlug);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  Future<void> _openFile(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Cannot open file")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<Course>(
        future: courseFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return const Center(child: Text("No data available"));
          }

          final course = snapshot.data!;

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 280,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.network(
                    course.thumbnail,
                    fit: BoxFit.cover,
                  ),
                ),
                leading: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.7),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),

                      Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 5,
                        child: SizedBox(
                          height: 50,
                          child: TabBar(
                            controller: tabController,
                            isScrollable: true,
                            labelColor: Colors.blue,
                            unselectedLabelColor: Colors.black,
                            tabs: const [
                              Tab(text: "Details"),
                              Tab(text: "Mock Test"),
                              Tab(text: "Quizzes"),
                              Tab(text: "PDFs"),
                              Tab(text: "Videos"),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      SizedBox(
                        height: 400,
                        child: TabBarView(
                          controller: tabController,
                          children: [
                            // Details Tab
                            SingleChildScrollView(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(course.description),
                              ),
                            ),

                            // Mock Test Tab
                            ListView.builder(
                              itemCount: course.mockExams.length,
                              itemBuilder: (context, index) {
                                final exam = course.mockExams[index];
                                return ListTile(
                                  title: Text(exam.title),
                                  subtitle: Text(
                                      "${exam.totalMarks} marks, ${exam.duration} hrs"),
                                );
                              },
                            ),

                            // Quizzes Tab
                            const Center(child: Text("Quizzes content here")),

                            // PDFs Tab
                            ListView.builder(
                              itemCount: course.pdfs.length,
                              itemBuilder: (context, index) {
                                final pdf = course.pdfs[index];
                                return Card(
                                  margin: const EdgeInsets.all(8.0),
                                  child: ListTile(
                                    leading: const Icon(
                                      Icons.picture_as_pdf,
                                      color: Colors.red,
                                    ),
                                    title: Text(pdf.title),
                                    subtitle: pdf.description != null
                                        ? Text(pdf.description!)
                                        : null,
                                    onTap: () => _openFile(pdf.filePath),
                                  ),
                                );
                              },
                            ),

                            // Videos Tab
                            ListView.builder(
                              itemCount: course.videos.length,
                              itemBuilder: (context, index) {
                                final video = course.videos[index];
                                return Card(
                                  margin: const EdgeInsets.all(8.0),
                                  child: ListTile(
                                    leading: const Icon(
                                      Icons.video_library,
                                      color: Colors.blue,
                                    ),
                                    title: Text(video.title),
                                    subtitle: video.description != null
                                        ? Text(video.description!)
                                        : null,
                                    onTap: () => _openFile(video.filePath),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
