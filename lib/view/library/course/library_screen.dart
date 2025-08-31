import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:lms_mobile/view_model/course/course_category_view_model.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CourseCategoryViewModel>();

    // Fetch categories only once
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!viewModel.isLoading && viewModel.categories.isEmpty) {
        context.read<CourseCategoryViewModel>().getCategoriesWithCourses();
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text("Categories")),
      body:
          viewModel.isLoading
              ? const Center(child: CircularProgressIndicator())
              : viewModel.categories.isEmpty
              ? const Center(child: Text("No categories found"))
              : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: viewModel.categories.length,
                itemBuilder: (context, index) {
                  final category = viewModel.categories[index];
                  final courses = category.courses ?? [];

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category title
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Text(
                          category.title ?? "Category",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      // Courses under the category
                      ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: courses.length,
                        itemBuilder: (context, courseIndex) {
                          final course = courses[courseIndex];
                          return InkWell(
                            onTap: () {
                              // Navigate to course detail with slug
                              context.push(
                                '/dashboard/library/course-detail',
                                extra: course.slug,
                              );
                            },
                            child: Container(
                              height: 100,
                              margin: const EdgeInsets.only(bottom: 12),
                              child: Card(
                                elevation: 3,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    // Thumbnail
                                    ClipRRect(
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(12),
                                        bottomLeft: Radius.circular(12),
                                      ),
                                      child:
                                          course.thumbnail != null
                                              ? Image.network(
                                                course.thumbnail!,
                                                width: 120,
                                                height: double.infinity,
                                                fit: BoxFit.cover,
                                              )
                                              : Container(
                                                width: 120,
                                                height: double.infinity,
                                                color: Colors.grey[300],
                                                child: const Icon(
                                                  Icons.image,
                                                  size: 40,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                    ),

                                    // Title and Price
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              course.title ?? "",
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              course.price != null &&
                                                      course.price!.isNotEmpty
                                                  ? "\$${course.price}"
                                                  : "Free",
                                              style: const TextStyle(
                                                color: Colors.green,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 16),
                    ],
                  );
                },
              ),
    );
  }
}
