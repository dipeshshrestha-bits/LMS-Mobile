// import 'package:flutter/material.dart';
// import 'package:lms_mobile/screens/all_courses_screens/Model/course_filter.dart';
// import 'package:lms_mobile/screens/all_courses_screens/view_model.dart/course_provider.dart';
// import 'package:lms_mobile/screens/home_screen.dart';
// import 'dart:async';

// extension StringExtension on String {
//   String capitalize() {
//     return "${this[0].toUpperCase()}${substring(1)}";
//   }
// }

// class _TabBarDelegate extends SliverPersistentHeaderDelegate {
//   final TabBar tabBar;

//   _TabBarDelegate(this.tabBar);

//   @override
//   double get minExtent => tabBar.preferredSize.height;

//   @override
//   double get maxExtent => tabBar.preferredSize.height;

//   @override
//   Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
//     return Container(
//       color: Colors.white,
//       child: tabBar,
//     );
//   }

//   @override
//   bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
//     return false;
//   }
// }

// class AllCatgoriesScreen extends StatefulWidget {
//   final int categoryId;
//   final String? categoryTitle;
//   final String? subtitle;

//   const AllCatgoriesScreen({
//     super.key,
//     required this.categoryId,
//     required this.categoryTitle,
//     required this.subtitle,
//   });

//   @override
//   State<AllCatgoriesScreen> createState() => _AllCatgoriesScreenState();
// }

// class _AllCatgoriesScreenState extends State<AllCatgoriesScreen>
//     with TickerProviderStateMixin {
//   late CourseState courseState;
//   late TabController _tabController;
//   late AnimationController _filterAnimationController;
  
//   final ScrollController _scrollController = ScrollController();
//   final TextEditingController _searchController = TextEditingController();
//   Timer? _debounceTimer;
  
//   bool _showFilters = false;
//   bool _isSearchActive = false;

//   @override
//   void initState() {
//     super.initState();
    
//     _tabController = TabController(length: 4, vsync: this);
//     _filterAnimationController = AnimationController(
//       duration: Duration(milliseconds: 300),
//       vsync: this,
//     );
    
//     courseState = CourseState();
//     courseState.initialize(widget.categoryId);
    
//     _setupListeners();
//   }

//   void _setupListeners() {
//     _scrollController.addListener(() {
//       if (_scrollController.position.pixels >= 
//           _scrollController.position.maxScrollExtent - 200) {
//         courseState.loadMoreCourses();
//       }
//     });
    
//     _searchController.addListener(() {
//       _debounceTimer?.cancel();
//       _debounceTimer = Timer(Duration(milliseconds: 500), () {
//         if (_searchController.text.isNotEmpty) {
//           courseState.searchCourses(_searchController.text);
//         } else {
//           courseState.clearFilters();
//         }
//       });
//     });
    
//     _tabController.addListener(() {
//       if (!_tabController.indexIsChanging) {
//         _onTabChanged(_tabController.index);
//       }
//     });
//   }

//   void _onTabChanged(int index) {
//     CourseFilter filter;
//     switch (index) {
//       case 0:
//         filter = CourseFilter();
//         break;
//       case 1:
//         filter = CourseFilter(isFree: true);
//         break;
//       case 2:
//         filter = CourseFilter(isPopular: true);
//         break;
//       case 3:
//         filter = CourseFilter(sortBy: CourseSortBy.newest, ascending: false);
//         break;
//       default:
//         filter = CourseFilter();
//     }
//     courseState.applyFilter(filter);
//   }

//   void _toggleSearch() {
//     setState(() {
//       _isSearchActive = !_isSearchActive;
//       if (!_isSearchActive) {
//         _searchController.clear();
//         courseState.clearFilters();
//       }
//     });
//   }

//   void _toggleFilters() {
//     setState(() {
//       _showFilters = !_showFilters;
//       if (_showFilters) {
//         _filterAnimationController.forward();
//       } else {
//         _filterAnimationController.reverse();
//       }
//     });
//   }

//   String _getSortByLabel(CourseSortBy sortBy) {
//     switch (sortBy) {
//       case CourseSortBy.title:
//         return 'Title';
//       case CourseSortBy.rating:
//         return 'Rating';
//       case CourseSortBy.studentsCount:
//         return 'Students';
//       case CourseSortBy.newest:
//         return 'Newest';
//       case CourseSortBy.price:
//         return 'Price';
//       case CourseSortBy.duration:
//         return 'Duration';
//     }
//   }

//   void _navigateToCourse(Course course) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(course.title),
//         content: Text(course.description ?? 'No description available'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text('Close'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       body: CustomScrollView(
//         controller: _scrollController,
//         slivers: [
//           _buildSliverAppBar(),
//           _buildTabBarSliver(),
//           _buildFilterSliver(),
//           _buildCoursesSliver(),
//         ],
//       ),
//       floatingActionButton: _buildFloatingActionButton(),
//     );
//   }

//   Widget _buildSliverAppBar() {
//     return SliverAppBar(
//       expandedHeight: 120,
//       floating: false,
//       pinned: true,
//       backgroundColor: Colors.white,
//       leading: IconButton(
//         icon: Icon(Icons.arrow_back, color: Colors.black87),
//         onPressed: () => Navigator.pop(context),
//       ),
//       actions: [
//         IconButton(
//           icon: Icon(
//             _isSearchActive ? Icons.search_off : Icons.search,
//             color: Colors.black87,
//           ),
//           onPressed: _toggleSearch,
//         ),
//         IconButton(
//           icon: Icon(
//             _showFilters ? Icons.filter_list_off : Icons.filter_list,
//             color: Colors.black87,
//           ),
//           onPressed: _toggleFilters,
//         ),
//       ],
//       flexibleSpace: FlexibleSpaceBar(
//         title: _isSearchActive ? null : Text(
//           "Courses for ${widget.categoryTitle}",
//           style: TextStyle(
//             color: Colors.black87,
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),
//         background: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [Colors.blue[50]!, Colors.white],
//             ),
//           ),
//           child: _isSearchActive ? _buildSearchBar() : _buildHeaderInfo(),
//         ),
//       ),
//     );
//   }

//   Widget _buildSearchBar() {
//     return Padding(
//       padding: EdgeInsets.fromLTRB(16, kToolbarHeight + 20, 16, 16),
//       child: TextField(
//         controller: _searchController,
//         autofocus: true,
//         decoration: InputDecoration(
//           hintText: 'Search courses in ${widget.categoryTitle}...',
//           prefixIcon: Icon(Icons.search),
//           suffixIcon: _searchController.text.isNotEmpty
//               ? IconButton(
//                   icon: Icon(Icons.clear),
//                   onPressed: () {
//                     _searchController.clear();
//                     courseState.clearFilters();
//                   },
//                 )
//               : null,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(25),
//             borderSide: BorderSide.none,
//           ),
//           filled: true,
//           fillColor: Colors.white,
//         ),
//       ),
//     );
//   }

//   Widget _buildHeaderInfo() {
//     return Padding(
//       padding: EdgeInsets.fromLTRB(16, kToolbarHeight + 20, 16, 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (widget.subtitle != null)
//             Text(
//               widget.subtitle!,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey[600],
//               ),
//             ),
//           SizedBox(height: 8),
//           AnimatedBuilder(
//             animation: courseState,
//             builder: (context, child) {
//               return Text(
//                 "${courseState.totalItems} courses available",
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.blue[700],
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTabBarSliver() {
//     return SliverPersistentHeader(
//       pinned: true,
//       delegate: _TabBarDelegate(
//         TabBar(
//           controller: _tabController,
//           labelColor: Colors.blue[700],
//           unselectedLabelColor: Colors.grey[600],
//           indicatorColor: Colors.blue[700],
//           tabs: [
//             Tab(text: 'All'),
//             Tab(text: 'Free'),
//             Tab(text: 'Popular'),
//             Tab(text: 'Newest'),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildFilterSliver() {
//     return SliverToBoxAdapter(
//       child: AnimatedBuilder(
//         animation: _filterAnimationController,
//         builder: (context, child) {
//           return SizeTransition(
//             sizeFactor: _filterAnimationController,
//             child: _buildAdvancedFilters(),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildAdvancedFilters() {
//     return Container(
//       color: Colors.white,
//       padding: EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Filters',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           SizedBox(height: 16),
          
//           Text('Sort By:', style: TextStyle(fontWeight: FontWeight.w600)),
//           SizedBox(height: 8),
//           Wrap(
//             spacing: 8,
//             children: CourseSortBy.values.map((sortBy) {
//               return FilterChip(
//                 label: Text(_getSortByLabel(sortBy)),
//                 selected: courseState.currentFilter.sortBy == sortBy,
//                 onSelected: (selected) {
//                   if (selected) {
//                     final newFilter = courseState.currentFilter.copyWith(
//                       sortBy: sortBy,
//                     );
//                     courseState.applyFilter(newFilter);
//                   }
//                 },
//               );
//             }).toList(),
//           ),
          
//           SizedBox(height: 16),
          
//           Text('Level:', style: TextStyle(fontWeight: FontWeight.w600)),
//           SizedBox(height: 8),
//           Wrap(
//             spacing: 8,
//             children: CourseLevel.values.map((level) {
//               return FilterChip(
//                 label: Text(level.toString().split('.').last.capitalize()),
//                 selected: courseState.currentFilter.level == level,
//                 onSelected: (selected) {
//                   final newFilter = courseState.currentFilter.copyWith(
//                     level: selected ? level : null,
//                   );
//                   courseState.applyFilter(newFilter);
//                 },
//               );
//             }).toList(),
//           ),
          
//           SizedBox(height: 16),
          
//           Text('Minimum Rating:', style: TextStyle(fontWeight: FontWeight.w600)),
//           Slider(
//             value: courseState.currentFilter.minRating ?? 0,
//             min: 0,
//             max: 5,
//             divisions: 10,
//             label: (courseState.currentFilter.minRating ?? 0).toStringAsFixed(1),
//             onChanged: (value) {
//               final newFilter = courseState.currentFilter.copyWith(
//                 minRating: value,
//               );
//               courseState.applyFilter(newFilter);
//             },
//           ),
          
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               TextButton(
//                 onPressed: () {
//                   courseState.clearFilters();
//                 },
//                 child: Text('Clear'),
//               ),
//               ElevatedButton(
//                 onPressed: () {
//                   _toggleFilters();
//                 },
//                 child: Text('Apply'),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCoursesSliver() {
//     return AnimatedBuilder(
//       animation: courseState,
//       builder: (context, child) {
//         if (courseState.isLoading && courseState.courses.isEmpty) {
//           return SliverToBoxAdapter(child: _buildLoadingState());
//         }
        
//         if (courseState.error != null && courseState.courses.isEmpty) {
//           return SliverToBoxAdapter(child: _buildErrorState());
//         }
        
//         if (courseState.courses.isEmpty) {
//           return SliverToBoxAdapter(child: _buildEmptyState());
//         }
        
//         return SliverPadding(
//           padding: EdgeInsets.all(16),
//           sliver: SliverList(
//             delegate: SliverChildBuilderDelegate(
//               (context, index) {
//                 if (index < courseState.courses.length) {
//                   return _buildCourseCard(courseState.courses[index]);
//                 } else if (courseState.isLoadingMore) {
//                   return _buildLoadingCard();
//                 }
//                 return null;
//               },
//               childCount: courseState.courses.length + 
//                          (courseState.isLoadingMore ? 1 : 0),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildCourseCard(Course course) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: Offset(0, 2),
//           ),
//         ],
//       ),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(12),
//         onTap: () => _navigateToCourse(course),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               height: 180,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
//                 gradient: LinearGradient(
//                   colors: [Colors.blue[400]!, Colors.blue[600]!],
//                 ),
//               ),
//               child: Stack(
//                 children: [
//                   Center(
//                     child: Icon(
//                       Icons.play_circle_outline,
//                       size: 60,
//                       color: Colors.white70,
//                     ),
//                   ),
//                   Positioned(
//                     top: 12,
//                     left: 12,
//                     child: Row(
//                       children: [
//                         if (course.isFree)
//                           Container(
//                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                             decoration: BoxDecoration(
//                               color: Colors.green,
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: Text(
//                               'FREE',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 10,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         if (course.isPopular) ...[
//                           if (course.isFree) SizedBox(width: 8),
//                           Container(
//                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                             decoration: BoxDecoration(
//                               color: Colors.orange,
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: Text(
//                               'POPULAR',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 10,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ],
//                     ),
//                   ),
//                   Positioned(
//                     top: 12,
//                     right: 12,
//                     child: Container(
//                       padding: EdgeInsets.all(6),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.8),
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Icon(
//                         Icons.bookmark_border,
//                         size: 20,
//                         color: Colors.grey[700],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     course.title,
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   SizedBox(height: 4),
//                   Text(
//                     course.subtitle,
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.grey[600],
//                     ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   SizedBox(height: 8),
//                   Row(
//                     children: [
//                       Icon(Icons.person, size: 16, color: Colors.grey[600]),
//                       SizedBox(width: 4),
//                       Text(
//                         course.instructor,
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey[600],
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 8),
//                   Row(
//                     children: [
//                       if (course.rating != null) ...[
//                         Icon(Icons.star, size: 16, color: Colors.amber),
//                         SizedBox(width: 2),
//                         Text(
//                           course.rating!.toStringAsFixed(1),
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                         SizedBox(width: 8),
//                       ],
//                       if (course.studentsCount != null) ...[
//                         Icon(Icons.people, size: 16, color: Colors.grey[600]),
//                         SizedBox(width: 2),
//                         Text(
//                           '${course.studentsCount}',
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Colors.grey[600],
//                           ),
//                         ),
//                         SizedBox(width: 8),
//                       ],
//                       if (course.duration != null) ...[
//                         Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
//                         SizedBox(width: 2),
//                         Text(
//                           '${course.duration}h',
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Colors.grey[600],
//                           ),
//                         ),
//                       ],
//                       Spacer(),
//                       Container(
//                         padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: course.isFree ? Colors.green[50] : Colors.blue[50],
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text(
//                           course.payment,
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.bold,
//                             color: course.isFree ? Colors.green[700] : Colors.blue[700],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 8),
//                   if (course.level != null)
//                     Container(
//                       padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//                       decoration: BoxDecoration(
//                         color: _getLevelColor(course.level!),
//                         borderRadius: BorderRadius.circular(4),
//                       ),
//                       child: Text(
//                         course.level!.toUpperCase(),
//                         style: TextStyle(
//                           fontSize: 10,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Color _getLevelColor(String level) {
//     switch (level.toLowerCase()) {
//       case 'beginner':
//         return Colors.green;
//       case 'intermediate':
//         return Colors.orange;
//       case 'advanced':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }

//   Widget _buildLoadingState() {
//     return Container(
//       padding: EdgeInsets.all(32),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           CircularProgressIndicator(),
//           SizedBox(height: 16),
//           Text(
//             'Loading courses...',
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.grey[600],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildErrorState() {
//     return Container(
//       padding: EdgeInsets.all(32),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             Icons.error_outline,
//             size: 64,
//             color: Colors.red[300],
//           ),
//           SizedBox(height: 16),
//           Text(
//             'Something went wrong',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Colors.grey[800],
//             ),
//           ),
//           SizedBox(height: 8),
//           Text(
//             courseState.error ?? 'Unknown error occurred',
//             style: TextStyle(
//               fontSize: 14,
//               color: Colors.grey[600],
//             ),
//             textAlign: TextAlign.center,
//           ),
//           SizedBox(height: 16),
//           ElevatedButton(
//             onPressed: () => courseState.refreshCourses(),
//             child: Text('Try Again'),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Container(
//       padding: EdgeInsets.all(32),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             Icons.school_outlined,
//             size: 64,
//             color: Colors.grey[400],
//           ),
//           SizedBox(height: 16),
//           Text(
//             'No courses found',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Colors.grey[800],
//             ),
//           ),
//           SizedBox(height: 8),
//           Text(
//             'Try adjusting your filters or search terms',
//             style: TextStyle(
//               fontSize: 14,
//               color: Colors.grey[600],
//             ),
//             textAlign: TextAlign.center,
//           ),
//           SizedBox(height: 16),
//           ElevatedButton(
//             onPressed: () => courseState.clearFilters(),
//             child: Text('Clear Filters'),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildLoadingCard() {
//     return Container(
//       margin: EdgeInsets.only(bottom: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(16),
//         child: Row(
//           children: [
//             CircularProgressIndicator(strokeWidth: 2),
//             SizedBox(width: 16),
//             Text(
//               'Loading more courses...',
//               style: TextStyle(
//                 color: Colors.grey[600],
//                 fontSize: 14,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget? _buildFloatingActionButton() {
//     return FloatingActionButton(
//       onPressed: () {
//         _scrollController.animateTo(
//           0,
//           duration: Duration(milliseconds: 500),
//           curve: Curves.easeInOut,
//         );
//       },
//       child: Icon(Icons.keyboard_arrow_up),
//       backgroundColor: Colors.blue[700],
//     );
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     _filterAnimationController.dispose();
//     _scrollController.dispose();
//     _searchController.dispose();
//     _debounceTimer?.cancel();
//     courseState.dispose();
//     super.dispose();
//   }
// }