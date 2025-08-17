import 'package:flutter/material.dart';
import 'package:lms_mobile/constant/app_color.dart';
import 'package:lms_mobile/view_model/course_view_mdoel.dart';
import 'package:provider/provider.dart';
import 'package:lms_mobile/repository/course_repository.dart';
import 'package:lms_mobile/core/services/course_services.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:
          (_) => CourseProvider(
            courseRepository: CourseRepository(courseService: CourseService()),
          )..fetchCourses(), // fetch on provider init
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Courses",
            style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white),
          ),
          backgroundColor: AppColor.primary,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.bookmark_border,
                      color: Colors.white,
                    ),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.download, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
        body: Consumer<CourseProvider>(
          builder: (context, provider, _) {
            return Column(
              children: [
                // Search TextFormField
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Search Courses',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    ),
                    onChanged: (value) {},
                  ),
                ),
                // Courses List
                Expanded(
                  child:
                      provider.isLoading
                          ? Center(child: CircularProgressIndicator())
                          : provider.error != null
                          ? Center(child: Text(provider.error!))
                          : provider.courses == null ||
                              provider.courses!.data!.courses.isEmpty
                          ? Center(child: Text('No Courses Found'))
                          : ListView.builder(
                            itemCount: provider.courses!.data!.courses.length,
                            itemBuilder: (context, index) {
                              final course =
                                  provider.courses!.data!.courses[index];
                              return Card(
                                margin: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      // Image / Thumbnail
                                      course.thumbnail != null
                                          ? Image.network(
                                            course.thumbnail!,
                                            width: 100, // bigger width
                                            height: 100, // bigger height
                                            fit: BoxFit.cover,
                                          )
                                          : CircleAvatar(
                                            radius: 50, // bigger radius
                                            child: Icon(Icons.book),
                                          ),
                                      SizedBox(width: 12),
                                      // Text content
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              course.title ?? 'No Title',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            SizedBox(height: 6),
                                            Text(
                                              'Price: ${course.price ?? 'Free'}',
                                            ),
                                            if (course.highlightTag != null)
                                              Text(
                                                course.highlightTag.toString(),
                                                style: TextStyle(
                                                  color: Colors.red,
                                                  fontWeight: FontWeight.bold,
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
              ],
            );
          },
        ),
      ),
    );
  }
}
