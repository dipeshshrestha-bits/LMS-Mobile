// enum CourseSortBy {
//   title,
//   rating,
//   studentsCount,
//   newest,
//   price,
//   duration,
// }

// enum CourseLevel {
//   beginner,
//   intermediate,
//   advanced,
// }

// class CourseFilter {
//   final String? searchQuery;
//   final bool? isFree;
//   final bool? isPopular;
//   final CourseLevel? level;
//   final List<String>? tags;
//   final CourseSortBy sortBy;
//   final bool ascending;
//   final double? minRating;
//   final int? maxPrice;

//   CourseFilter({
//     this.searchQuery,
//     this.isFree,
//     this.isPopular,
//     this.level,
//     this.tags,
//     this.sortBy = CourseSortBy.title,
//     this.ascending = true,
//     this.minRating,
//     this.maxPrice,
//   });

//   CourseFilter copyWith({
//     String? searchQuery,
//     bool? isFree,
//     bool? isPopular,
//     CourseLevel? level,
//     List<String>? tags,
//     CourseSortBy? sortBy,
//     bool? ascending,
//     double? minRating,
//     int? maxPrice,
//   }) {
//     return CourseFilter(
//       searchQuery: searchQuery ?? this.searchQuery,
//       isFree: isFree ?? this.isFree,
//       isPopular: isPopular ?? this.isPopular,
//       level: level ?? this.level,
//       tags: tags ?? this.tags,
//       sortBy: sortBy ?? this.sortBy,
//       ascending: ascending ?? this.ascending,
//       minRating: minRating ?? this.minRating,
//       maxPrice: maxPrice ?? this.maxPrice,
//     );
//   }
// }