import 'package:flutter/material.dart';
import 'package:lms_mobile/view_model/course/course_category_view_model.dart';
import 'package:provider/provider.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';

class CourseCategoryScreen extends StatelessWidget {
  const CourseCategoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CourseCategoryViewModel()..getCourseCategories(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Course Categories')),
        body: Consumer<CourseCategoryViewModel>(
          builder: (context, viewModel, child) {
            if (viewModel.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (viewModel.categories.isEmpty) {
              // <-- Use getter here
              return const Center(child: Text('No categories found.'));
            }

            return ListView.builder(
              itemCount: viewModel.categories.length,
              itemBuilder: (context, index) {
                final category =
                    viewModel.categories[index]; // <-- Use getter here

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 2,
                  child: ExpansionTile(
                    title: Text(
                      category.title ?? "No Title",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(category.slug ?? ""),
                    children:
                        category.subCategory?.map((sub) {
                          return ListTile(
                            title: Text(sub.title ?? "No Title"),
                            subtitle: Text(
                              "Total courses: ${sub.totalCourse ?? 0}",
                            ),
                            leading: const Icon(Icons.book, color: Colors.blue),
                          );
                        }).toList() ??
                        [],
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
