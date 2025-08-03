// import 'dart:async';
// import 'package:lms_mobile/models/course.dart';
// import 'package:lms_mobile/models/course_filter.dart';
// import 'package:lms_mobile/models/paginated_course_response.dart';

// class CourseApiService {
//   static Future<PaginatedCourseResponse> fetchCoursesByCategory({
//     required int categoryId,
//     int page = 1,
//     int limit = 10,
//     CourseFilter? filter,
//   }) async {
//     // Simulate API delay
//     await Future.delayed(Duration(milliseconds: 800));
    
//     // Generate mock courses for the category
//     List<Course> allCourses = await _generateMockCourses(categoryId);
    
//     // Apply filters
//     if (filter != null) {
//       allCourses = _applyFilters(allCourses, filter);
//     }
    
//     // Apply sorting
//     if (filter?.sortBy != null) {
//       allCourses = _applySorting(allCourses, filter!.sortBy, filter.ascending);
//     }
    
//     // Apply pagination
//     final startIndex = (page - 1) * limit;
//     final endIndex = startIndex + limit;
//     final paginatedCourses = allCourses.skip(startIndex).take(limit).toList();
    
//     return PaginatedCourseResponse(
//       courses: paginatedCourses,
//       currentPage: page,
//       totalPages: (allCourses.length / limit).ceil(),
//       totalItems: allCourses.length,
//       hasNextPage: endIndex < allCourses.length,
//     );
//   }

//   static Future<List<String>> getCourseTags(int categoryId) async {
//     await Future.delayed(Duration(milliseconds: 300));
    
//     // Return category-specific tags
//     Map<int, List<String>> categoryTags = {
//       1: ['Flutter', 'Dart', 'Mobile', 'Cross-platform', 'UI/UX'],
//       2: ['React', 'JavaScript', 'HTML', 'CSS', 'Frontend'],
//       3: ['Adobe', 'Photoshop', 'Illustrator', 'Design', 'Creative'],
//       4: ['Python', 'Data Analysis', 'Machine Learning', 'Statistics'],
//       5: ['SEO', 'Social Media', 'Analytics', 'Content Marketing'],
//     };
    
//     return categoryTags[categoryId] ?? ['General', 'Learning', 'Skills'];
//   }

//   static Future<List<Course>> _generateMockCourses(int categoryId) async {
//     final now = DateTime.now();
    
//     // Generate courses based on category
//     Map<int, List<Map<String, dynamic>>> categoryData = {
//       1: [ // Technology/Flutter
//         {
//           'title': 'Flutter Complete Course 2024',
//           'subtitle': 'Master Flutter development from basics to advanced',
//           'instructor': 'John Doe',
//           'payment': 'Free',
//           'isFree': true,
//           'rating': 4.8,
//           'studentsCount': 1500,
//           'level': 'Beginner',
//           'duration': 40,
//           'description': 'Complete Flutter course covering widgets, state management, and more.',
//         },
//         {
//           'title': 'Advanced Flutter Development',
//           'subtitle': 'Build production-ready Flutter apps',
//           'instructor': 'Jane Smith',
//           'payment': '\$299',
//           'isFree': false,
//           'rating': 4.9,
//           'studentsCount': 800,
//           'level': 'Advanced',
//           'duration': 60,
//           'description': 'Advanced concepts including performance optimization and complex animations.',
//         },
//         {
//           'title': 'Flutter State Management',
//           'subtitle': 'Master Provider, Bloc, and Riverpod',
//           'instructor': 'Mike Johnson',
//           'payment': '\$199',
//           'isFree': false,
//           'rating': 4.7,
//           'studentsCount': 950,
//           'level': 'Intermediate',
//           'duration': 25,
//           'description': 'Deep dive into Flutter state management solutions.',
//         },
//         {
//           'title': 'Flutter UI/UX Design',
//           'subtitle': 'Create beautiful and responsive user interfaces',
//           'instructor': 'Sarah Connor',
//           'payment': '\$179',
//           'isFree': false,
//           'rating': 4.6,
//           'studentsCount': 720,
//           'level': 'Intermediate',
//           'duration': 35,
//           'description': 'Learn to design stunning UIs with Flutter widgets and animations.',
//         },
//         {
//           'title': 'Flutter Testing Fundamentals',
//           'subtitle': 'Unit, Widget, and Integration Testing',
//           'instructor': 'David Miller',
//           'payment': 'Free',
//           'isFree': true,
//           'rating': 4.5,
//           'studentsCount': 650,
//           'level': 'Intermediate',
//           'duration': 20,
//           'description': 'Complete guide to testing Flutter applications.',
//         },
//       ],
//       2: [ // Science
//         {
//           'title': 'Physics for Engineers',
//           'subtitle': 'Applied physics concepts for engineering',
//           'instructor': 'Dr. Sarah Wilson',
//           'payment': '\$149',
//           'isFree': false,
//           'rating': 4.6,
//           'studentsCount': 600,
//           'level': 'Intermediate',
//           'duration': 35,
//           'description': 'Physics principles applied to engineering problems.',
//         },
//         {
//           'title': 'Chemistry Fundamentals',
//           'subtitle': 'Basic chemistry for beginners',
//           'instructor': 'Prof. Alex Brown',
//           'payment': 'Free',
//           'isFree': true,
//           'rating': 4.4,
//           'studentsCount': 1200,
//           'level': 'Beginner',
//           'duration': 30,
//           'description': 'Introduction to basic chemistry concepts and reactions.',
//         },
//         {
//           'title': 'Advanced Mathematics',
//           'subtitle': 'Calculus and Linear Algebra',
//           'instructor': 'Dr. Robert Taylor',
//           'payment': '\$199',
//           'isFree': false,
//           'rating': 4.7,
//           'studentsCount': 450,
//           'level': 'Advanced',
//           'duration': 50,
//           'description': 'Advanced mathematical concepts for engineering and science.',
//         },
//       ],
//       3: [ // Art & Design
//         {
//           'title': 'Digital Art Masterclass',
//           'subtitle': 'Create stunning digital artwork',
//           'instructor': 'Maria Garcia',
//           'payment': '\$249',
//           'isFree': false,
//           'rating': 4.9,
//           'studentsCount': 700,
//           'level': 'Intermediate',
//           'duration': 45,
//           'description': 'Master digital art techniques and tools.',
//         },
//         {
//           'title': 'Sketching Basics',
//           'subtitle': 'Learn to sketch from scratch',
//           'instructor': 'David Lee',
//           'payment': 'Free',
//           'isFree': true,
//           'rating': 4.5,
//           'studentsCount': 1100,
//           'level': 'Beginner',
//           'duration': 20,
//           'description': 'Basic sketching techniques and fundamentals.',
//         },
//         {
//           'title': 'Adobe Photoshop Essentials',
//           'subtitle': 'Complete guide to photo editing',
//           'instructor': 'Lisa Chen',
//           'payment': '\$179',
//           'isFree': false,
//           'rating': 4.8,
//           'studentsCount': 890,
//           'level': 'Beginner',
//           'duration': 30,
//           'description': 'Learn professional photo editing with Photoshop.',
//         },
//       ],
//       4: [ // Business & Marketing
//         {
//           'title': 'Digital Marketing Fundamentals',
//           'subtitle': 'Complete digital marketing course',
//           'instructor': 'Mark Thompson',
//           'payment': '\$299',
//           'isFree': false,
//           'rating': 4.7,
//           'studentsCount': 950,
//           'level': 'Beginner',
//           'duration': 40,
//           'description': 'Learn SEO, social media marketing, and paid advertising.',
//         },
//         {
//           'title': 'Business Strategy',
//           'subtitle': 'Strategic planning and execution',
//           'instructor': 'Jennifer Walsh',
//           'payment': '\$399',
//           'isFree': false,
//           'rating': 4.6,
//           'studentsCount': 520,
//           'level': 'Advanced',
//           'duration': 55,
//           'description': 'Develop effective business strategies and implementation plans.',
//         },
//       ],
//       5: [ // Personal Development
//         {
//           'title': 'Public Speaking Mastery',
//           'subtitle': 'Overcome fear and speak with confidence',
//           'instructor': 'Tony Roberts',
//           'payment': 'Free',
//           'isFree': true,
//           'rating': 4.8,
//           'studentsCount': 1300,
//           'level': 'Beginner',
//           'duration': 25,
//           'description': 'Build confidence and master the art of public speaking.',
//         },
//         {
//           'title': 'Time Management Skills',
//           'subtitle': 'Productivity and organization techniques',
//           'instructor': 'Emma Davis',
//           'payment': '\$99',
//           'isFree': false,
//           'rating': 4.5,
//           'studentsCount': 780,
//           'level': 'Beginner',
//           'duration': 15,
//           'description': 'Learn effective time management and productivity techniques.',
//         },
//       ],
//     };
    
//     List<Map<String, dynamic>> courseData = categoryData[categoryId] ?? [
//       {
//         'title': 'General Course',
//         'subtitle': 'Learn something new',
//         'instructor': 'Generic Instructor',
//         'payment': 'Free',
//         'isFree': true,
//         'rating': 4.0,
//         'studentsCount': 100,
//         'level': 'Beginner',
//         'duration': 10,
//         'description': 'A general course for this category.',
//       }
//     ];
    
//     return courseData.asMap().entries.map((entry) {
//       int index = entry.key;
//       Map<String, dynamic> data = entry.value;
      
//       return Course(
//         id: (categoryId * 100) + index + 1,
//         title: data['title'],
//         subtitle: data['subtitle'],
//         instructor: data['instructor'],
//         payment: data['payment'],
//         image: 'assets/images/course_${index + 1}.png', // Updated path
//         isFree: data['isFree'],
//         rating: data['rating']?.toDouble(),
//         studentsCount: data['studentsCount'],
//         isPopular: data['rating'] > 4.7,
//         createdAt: now.subtract(Duration(days: index * 5)),
//         tags: ['Category$categoryId', data['level'], 'Popular'],
//         description: data['description'],
//         duration: data['duration'],
//         level: data['level'],
//       );
//     }).toList();
//   }

//   static List<Course> _applyFilters(List<Course> courses, CourseFilter filter) {
//     return courses.where((course) {
//       // Search filter
//       if (filter.searchQuery != null && filter.searchQuery!.isNotEmpty) {
//         final query = filter.searchQuery!.toLowerCase();
//         if (!course.title.toLowerCase().contains(query) &&
//             !course.instructor.toLowerCase().contains(query) &&
//             !course.tags.any((tag) => tag.toLowerCase().contains(query))) {
//           return false;
//         }
//       }
      
//       // Free filter
//       if (filter.isFree != null && course.isFree != filter.isFree) {
//         return false;
//       }
      
//       // Popular filter
//       if (filter.isPopular != null && course.isPopular != filter.isPopular) {
//         return false;
//       }
      
//       // Level filter
//       if (filter.level != null && 
//           course.level?.toLowerCase() != filter.level.toString().split('.').last) {
//         return false;
//       }
      
//       // Rating filter
//       if (filter.minRating != null && 
//           (course.rating == null || course.rating! < filter.minRating!)) {
//         return false;
//       }
      
//       // Tags filter
//       if (filter.tags != null && filter.tags!.isNotEmpty) {
//         bool hasMatchingTag = filter.tags!.any((filterTag) =>
//             course.tags.any((courseTag) => 
//                 courseTag.toLowerCase().contains(filterTag.toLowerCase())));
//         if (!hasMatchingTag) {
//           return false;
//         }
//       }
      
//       // Max price filter
//       if (filter.maxPrice != null && !course.isFree) {
//         double coursePrice = double.tryParse(
//             course.payment.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0;
//         if (coursePrice > filter.maxPrice!) {
//           // false;
//         }
//       }
      
//       return true;
//     }).toList();
//   }

//   static List<Course> _applySorting(List<Course> courses, CourseSortBy sortBy, bool ascending) {
//     List<Course> sortedCourses = List.from(courses);
    
//     sortedCourses.sort((a, b) {
//       int comparison;
//       switch (sortBy) {
//         case CourseSortBy.title:
//           comparison = a.title.compareTo(b.title);
//           break;
//         case CourseSortBy.rating:
//           comparison = (a.rating ?? 0).compareTo(b.rating ?? 0);
//           break;
//         case CourseSortBy.studentsCount:
//           comparison = (a.studentsCount ?? 0).compareTo(b.studentsCount ?? 0);
//           break;
//         case CourseSortBy.newest:
//           comparison = b.createdAt.compareTo(a.createdAt); // Newest first by default
//           break;
//         case CourseSortBy.price:
//           double aPrice = a.isFree ? 0 : double.tryParse(a.payment.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0;
//           double bPrice = b.isFree ? 0 : double.tryParse(b.payment.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0;
//           comparison = aPrice.compareTo(bPrice);
//           break;
//         case CourseSortBy.duration:
//           comparison = (a.duration ?? 0).compareTo(b.duration ?? 0);
//           break;
//       }
//       return ascending ? comparison : -comparison;
//     });
    
//     return sortedCourses;
//   }

//   // Additional utility methods for better functionality
  
//   /// Get courses count by filter criteria
//   static Future<Map<String, int>> getCoursesCounts(int categoryId) async {
//     List<Course> allCourses = await _generateMockCourses(categoryId);
    
//     return {
//       'all': allCourses.length,
//       'free': allCourses.where((course) => course.isFree).length,
//       'popular': allCourses.where((course) => course.isPopular).length,
//       'newest': allCourses.where((course) => 
//           course.createdAt.isAfter(DateTime.now().subtract(Duration(days: 30)))).length,
//     };
//   }

//   /// Search courses across all categories
//   static Future<List<Course>> searchAllCourses(String query) async {
//     List<Course> allCourses = [];
    
//     // Search across multiple categories
//     for (int categoryId = 1; categoryId <= 5; categoryId++) {
//       List<Course> categoryCourses = await _generateMockCourses(categoryId);
//       allCourses.addAll(categoryCourses);
//     }
    
//     if (query.isEmpty) return allCourses;
    
//     final searchQuery = query.toLowerCase();
//     return allCourses.where((course) =>
//         course?.title.toLowerCase().contains(searchQuery) ||
//         course?.instructor.toLowerCase().contains(searchQuery) ||
//         course.description?.toLowerCase().contains(searchQuery) == true ||
//         course.tags.any((tag) => tag.toLowerCase().contains(searchQuery))
//     ).toList();
//   }

//   /// Get featured courses (high rated and popular)
//   static Future<List<Course>> getFeaturedCourses({int limit = 5}) async {
//     List<Course> allCourses = [];
    
//     // Get courses from all categories
//     for (int categoryId = 1; categoryId <= 5; categoryId++) {
//       List<Course> categoryCourses = await _generateMockCourses(categoryId);
//       allCourses.addAll(categoryCourses);
//     }
    
//     // Filter and sort featured courses
//     List<Course> featuredCourses = allCourses
//         .where((course) => course.rating != null && course.rating! >= 4.7)
//         .toList();
    
//     featuredCourses.sort((a, b) => (b.rating ?? 0).compareTo(a.rating ?? 0));
    
//     return featuredCourses.take(limit).toList();
//   }
// }