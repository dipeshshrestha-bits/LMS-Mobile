import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_mobile/view_model/subscription/start_subscription_view_model.dart';
import 'package:provider/provider.dart';
import 'package:lms_mobile/view_model/cart/cart_view_model.dart';
import 'package:lms_mobile/view_model/course/course_category_view_model.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  _CategoryScreenState createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  bool _hasFetched = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_hasFetched) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final viewModel = context.read<CourseCategoryViewModel>();
        if (!viewModel.isLoading && viewModel.categories.isEmpty) {
          viewModel.getCategoriesWithCourses();
        }
      });
      _hasFetched = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CourseCategoryViewModel>();
    final cartViewModel = context.watch<CartViewModel>();
    final subscriptionViewModel = context.watch<SubscriptionViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => context.pushNamed('cart'),
          ),
        ],
      ),
      body: viewModel.isLoading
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
                        // Category Title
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

                        // Courses List
                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: courses.length,
                          itemBuilder: (context, courseIndex) {
                            final course = courses[courseIndex];
                            final isInCart = cartViewModel.isInCart(course);

                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              child: Card(
                                elevation: 3,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Thumbnail
                                    ClipRRect(
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(12),
                                        bottomLeft: Radius.circular(12),
                                      ),
                                      child: course.thumbnail != null
                                          ? Image.network(
                                              course.thumbnail!,
                                              width: 120,
                                              height: 100,
                                              fit: BoxFit.cover,
                                            )
                                          : Container(
                                              width: 120,
                                              height: 100,
                                              color: Colors.grey[300],
                                              child: const Icon(
                                                Icons.image,
                                                size: 40,
                                                color: Colors.grey,
                                              ),
                                            ),
                                    ),

                                    // Content (title, price, buttons)
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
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
                                              (course.price != null &&
                                                      course.price!.isNotEmpty)
                                                  ? "Rs. ${course.price}"
                                                  : "Free",
                                              style: const TextStyle(
                                                color: Colors.green,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 8),

                                            // Fix Row overflow by wrapping buttons inside Flexible + spacing
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Flexible(
                                                  child: ElevatedButton(
                                                    onPressed:
                                                        subscriptionViewModel
                                                                .isLoading
                                                            ? null
                                                            : () async {
                                                                await subscriptionViewModel
                                                                    .startSubscription(
                                                                  courseSlug:
                                                                      course.slug!,
                                                                );

                                                                if (subscriptionViewModel
                                                                        .errorMessage !=
                                                                    null) {
                                                                  ScaffoldMessenger.of(
                                                                    context,
                                                                  ).showSnackBar(
                                                                    SnackBar(
                                                                      content: Text(
                                                                        subscriptionViewModel
                                                                            .errorMessage!,
                                                                      ),
                                                                      backgroundColor:
                                                                          Colors.red,
                                                                    ),
                                                                  );
                                                                } else {
                                                                  context.pushNamed(
                                                                    'payment',
                                                                    extra:
                                                                        course.slug!,
                                                                  );
                                                                }
                                                              },
                                                    child: subscriptionViewModel
                                                            .isLoading
                                                        ? const SizedBox(
                                                            height: 16,
                                                            width: 16,
                                                            child:
                                                                CircularProgressIndicator(
                                                              strokeWidth: 2,
                                                            ),
                                                          )
                                                        : const Text(
                                                            "Start Subscription",
                                                          ),
                                                  ),
                                                ),
                                                const SizedBox(width: 10),

                                                // Cart Icon button
                                                IconButton(
                                                  icon: Icon(
                                                    Icons.shopping_cart,
                                                    color: isInCart
                                                        ? Colors.red
                                                        : Colors.grey,
                                                  ),
                                                  onPressed: () {
                                                    cartViewModel.toggleCourse(
                                                      course,
                                                    );
                                                  },
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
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
