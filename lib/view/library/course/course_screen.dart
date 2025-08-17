import 'package:flutter/material.dart';
import 'package:lms_mobile/view_model/course/course_view_model.dart';
import 'package:provider/provider.dart';

class CourseScreen extends StatelessWidget {
  final String categorySlug;
  final String categoryTitle;

  const CourseScreen({
    Key? key,
    required this.categorySlug,
    required this.categoryTitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CourseViewModel()..getCoursesByCategory(categorySlug),
      child: Scaffold(
        appBar: AppBar(title: Text(categoryTitle)),
        body: Consumer<CourseViewModel>(
          builder: (context, viewModel, child) {
            if (viewModel.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (viewModel.courses.isEmpty) {
              return const Center(child: Text("No courses found"));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: viewModel.courses.length,
              itemBuilder: (context, index) {
                final course = viewModel.courses[index];
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: course.thumbnail != null
                        ? Image.network(
                            course.thumbnail!,
                            width: 60,
                            fit: BoxFit.cover,
                          )
                        : null,
                    title: Text(course.title ?? "No title"),
                    subtitle: Text(course.price != null
                        ? "Price: ${course.price}"
                        : "Free"),
                    onTap: () {
                      print("Tapped on course: ${course.title}");
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
