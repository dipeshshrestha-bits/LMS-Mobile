import 'package:flutter/material.dart';
import 'package:lms_mobile/model/course/course.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:lms_mobile/view_model/course/course_view_model.dart';

class CourseDetailScreen extends StatefulWidget {
  final String courseSlug;

  const CourseDetailScreen({super.key, required this.courseSlug});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);

    // ✅ Fetch course detail when screen loads
    Future.microtask(() {
      final vm = context.read<CourseViewModel>();
      vm.getCourseDetail(widget.courseSlug);
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  Future<void> _openPdf(String url) async {
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Cannot open PDF')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Failed to open PDF: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CourseViewModel>();
    final courseDetail = vm.courseDetail;

    return Scaffold(
      backgroundColor: Colors.white,
      body: courseDetail == null
          ? vm.isLoading
              ? const Center(child: CircularProgressIndicator())
              : Center(
                  child: vm.errorMessage != null
                      ? Text(vm.errorMessage!)
                      : const Text("Course not found"),
                )
          : CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 280,
                  floating: false,
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Image.network(
                      courseDetail.data.course.thumbnail,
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
                          courseDetail.data.course.title,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          courseDetail.data.course.description,
                          style: TextStyle(
                            color: Colors.grey[700],
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 4,
                          child: TabBar(
                            controller: tabController,
                            labelColor: Colors.blue,
                            unselectedLabelColor: Colors.black,
                            tabs: const [
                              Tab(text: "Details"),
                              Tab(text: "Mock Test"),
                              Tab(text: "Quizzes"),
                              Tab(text: "PDFs"),
                            ],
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
                                child: Text(
                                  courseDetail.data.course.description,
                                  style: TextStyle(
                                    color: Colors.grey[700],
                                    height: 1.5,
                                  ),
                                ),
                              ),
                              // Mock Test Tab
                              const Center(
                                child: Text(
                                  "Mock Tests will appear here",
                                  style: TextStyle(fontSize: 18),
                                ),
                              ),
                              // Quizzes Tab
                              const Center(
                                child: Text(
                                  "Quizzes will appear here",
                                  style: TextStyle(fontSize: 18),
                                ),
                              ),
                              // PDFs Tab
                              vm.isLoading
                                  ? const Center(
                                      child: CircularProgressIndicator(),
                                    )
                                  : vm.errorMessage != null
                                      ? Center(child: Text(vm.errorMessage!))
                                      : vm.pdfs.isEmpty
                                          ? const Center(
                                              child: Text("No PDFs available"),
                                            )
                                          : ListView.builder(
                                              padding: const EdgeInsets.all(16),
                                              itemCount: vm.pdfs.length,
                                              itemBuilder: (context, index) {
                                                final pdf = vm.pdfs[index];
                                                return Card(
                                                  margin:
                                                      const EdgeInsets.only(
                                                          bottom: 12),
                                                  child: ListTile(
                                                    leading: const Icon(
                                                      Icons.picture_as_pdf,
                                                      color: Colors.red,
                                                      size: 36,
                                                    ),
                                                    title: Text(pdf.title),
                                                    subtitle: Text(
                                                        pdf.description ?? ''),
                                                    trailing: IconButton(
                                                      icon: const Icon(
                                                        Icons.download,
                                                        color: Colors.blue,
                                                      ),
                                                      onPressed: () =>
                                                          _openPdf(pdf.filePath),
                                                    ),
                                                    onTap: () =>
                                                        _openPdf(pdf.filePath),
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
            ),
    );
  }
}
