// all_categories_screen.dart
import 'package:flutter/material.dart';
import 'package:lms_mobile/model/course_category.dart';
import 'package:lms_mobile/view_model/category_view_%20model.dart';


class AllCatgoriesScreen extends StatefulWidget {
  final int categoryId;
  final String? categoryTitle;
  final String subtitle;
  final CategoryType categoryType;
  
  const AllCatgoriesScreen({
    super.key,
    required this.categoryId,
    required this.categoryTitle,
    required this.subtitle,
    this.categoryType = CategoryType.courses,
  });

  @override
  State<AllCatgoriesScreen> createState() => _AllCatgoriesScreenState();
}

class _AllCatgoriesScreenState extends State<AllCatgoriesScreen>
    with SingleTickerProviderStateMixin {
  
  late TabController tabController;
  late CategoryViewModel viewModel;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
    viewModel = CategoryViewModel();
    viewModel.addListener(_onViewModelChanged);
    viewModel.initialize(widget.categoryType);
  }

  @override
  void dispose() {
    tabController.dispose();
    viewModel.removeListener(_onViewModelChanged);
    viewModel.dispose();
    super.dispose();
  }

  void _onViewModelChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> onRefresh() async {
    await viewModel.onRefresh(widget.categoryType);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${widget.categoryTitle}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              widget.subtitle,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        bottom: TabBar(
          controller: tabController,
          labelColor: viewModel.config.primaryColor,
          unselectedLabelColor: Colors.grey,
          indicatorColor: viewModel.config.primaryColor,
          indicatorWeight: 3,
          tabs: [
            Tab(text: "All (${viewModel.allItems.length})"),
            Tab(text: "Popular (${viewModel.popularItems.length})"),
            Tab(text: "New (${viewModel.newItems.length})"),
          ],
        ),
      ),
      
      body: viewModel.isLoading ? _buildLoadingScreen() : _buildTabContent(),
    );
  }

  Widget _buildLoadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: viewModel.config.primaryColor),
          const SizedBox(height: 16),
          Text(
            viewModel.config.loadingMessage,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    return TabBarView(
      controller: tabController,
      children: [
        _buildItemList(viewModel.allItems, "All ${viewModel.config.name}"),
        _buildItemList(viewModel.popularItems, "Popular ${viewModel.config.name}"),
        _buildItemList(viewModel.newItems, "New ${viewModel.config.name}"),
      ],
    );
  }

  Widget _buildItemList(List<CategoryItem> items, String title) {
    if (items.isEmpty) {
      return _buildEmptyState(title);
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return _buildEnhancedItemCard(item);
        },
      ),
    );
  }

  Widget _buildEmptyState(String title) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            viewModel.config.defaultIcon,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            viewModel.config.emptyStateMessage,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Check back later for new content",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedItemCard(CategoryItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Opening ${item.title}..."),
              backgroundColor: viewModel.config.primaryColor,
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Course thumbnail
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: viewModel.config.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: item.imageUrl != null 
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            item.imageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Icon(
                              viewModel.config.defaultIcon,
                              color: viewModel.config.primaryColor,
                              size: 35,
                            ),
                          ),
                        )
                      : Icon(
                          viewModel.config.defaultIcon,
                          color: viewModel.config.primaryColor,
                          size: 35,
                        ),
                  ),
                  
                  const SizedBox(width: 16),
                  
                  // Course info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            if (item.isNew)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  "NEW",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        
                        const SizedBox(height: 6),
                        
                        Text(
                          item.description,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        
                        const SizedBox(height: 8),
                        
                        // Instructor
                        Row(
                          children: [
                            Icon(Icons.person_outline, size: 16, color: Colors.grey[500]),
                            const SizedBox(width: 4),
                            Text(
                              item.instructor,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Course details row
              Row(
                children: [
                  // Rating
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        "${item.rating}",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(width: 20),
                  
                  // Students count
                  Row(
                    children: [
                      Icon(Icons.people_outline, color: Colors.grey[500], size: 16),
                      const SizedBox(width: 4),
                      Text(
                        "${item.count} ${viewModel.config.countLabel}",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  
                  const Spacer(),
                  
                  // Duration and Level
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.access_time, size: 14, color: Colors.grey[500]),
                          const SizedBox(width: 4),
                          Text(
                            item.duration,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: _getLevelColor(item.level).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          item.level,
                          style: TextStyle(
                            fontSize: 11,
                            color: _getLevelColor(item.level),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Action button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Starting ${item.title}..."),
                        backgroundColor: viewModel.config.primaryColor,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: viewModel.config.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Start Learning",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Color _getLevelColor(String level) {
    switch (level.toLowerCase()) {
      case 'beginner':
        return Colors.green;
      case 'intermediate':
        return Colors.orange;
      case 'advanced':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }
}