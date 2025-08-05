import 'package:flutter/material.dart';

// Category data model
class Category {
  final int id;
  final String title;
  final String subtitle;
  final int courseCount;
  final CategoryType type;
  final IconData icon;
  final Color color;
  final String description;

  Category({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.courseCount,
    required this.type,
    required this.icon,
    required this.color,
    required this.description,
  });
}

enum CategoryType {
  technology,
  science,
  art,
  business,
  languages,
  courses,
}

// Home Screen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Category> categories = [
    Category(
      id: 1,
      title: "Technology",
      subtitle: "Latest Tech Trends",
      courseCount: 6,
      type: CategoryType.technology,
      icon: Icons.computer,
      color: const Color(0xFF2196F3),
      description: "Learn cutting-edge technologies",
    ),
    Category(
      id: 2,
      title: "Science",
      subtitle: "Discover & Explore",
      courseCount: 10,
      type: CategoryType.science,
      icon: Icons.science,
      color: const Color(0xFF4CAF50),
      description: "Explore the wonders of science",
    ),
    Category(
      id: 3,
      title: "Art",
      subtitle: "Creative Expression",
      courseCount: 8,
      type: CategoryType.art,
      icon: Icons.palette,
      color: const Color(0xFF9C27B0),
      description: "Unleash your creativity",
    ),
    Category(
      id: 4,
      title: "Business",
      subtitle: "Growth & Strategy",
      courseCount: 15,
      type: CategoryType.business,
      icon: Icons.business_center,
      color: const Color(0xFFFF9800),
      description: "Master business skills",
    ),
    Category(
      id: 5,
      title: "Languages",
      subtitle: "Global Communication",
      courseCount: 6,
      type: CategoryType.languages,
      icon: Icons.language,
      color: const Color(0xFF00BCD4),
      description: "Connect with the world",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildFeaturedSection(),
              const SizedBox(height: 30),
              _buildCategoriesSection(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hello, Learner! 👋",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "What would you like to learn today?",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Icon(
                  Icons.person,
                  color: Colors.blue[700],
                  size: 30,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(Icons.search, color: Colors.grey[400]),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "Search courses, topics...",
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Featured Course",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Complete Flutter Development",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Master mobile app development with our comprehensive Flutter course",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF667eea),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Start Learning",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(40),
            ),
            child: const Icon(
              Icons.play_circle_outline,
              color: Colors.white,
              size: 40,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Categories",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  "See All",
                  style: TextStyle(
                    color: Color(0xFF2196F3),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.1,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return _buildCategoryCard(categories[index]);
          },
        ),
      ],
    );
  }

  Widget _buildCategoryCard(Category category) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AllCatgoriesScreen(
              categoryId: category.id,
              categoryTitle: category.title,
              subtitle: category.subtitle,
              categoryType: category.type,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: category.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(
                category.icon,
                color: category.color,
                size: 30,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              category.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              "${category.courseCount} Courses",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: category.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "Explore",
                style: TextStyle(
                  color: category.color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Enhanced AllCategoriesScreen with dynamic course data
class CategoryItem {
  final String id;
  final String title;
  final String description;
  final double rating;
  final int count;
  final bool isNew;
  final String? imageUrl;
  final String instructor;
  final String duration;
  final String level;

  CategoryItem({
    required this.id,
    required this.title,
    required this.description,
    required this.rating,
    required this.count,
    required this.isNew,
    this.imageUrl,
    required this.instructor,
    required this.duration,
    required this.level,
  });
}

class CategoryConfig {
  final String name;
  final String countLabel;
  final IconData defaultIcon;
  final Color primaryColor;
  final String emptyStateMessage;
  final String loadingMessage;

  CategoryConfig({
    required this.name,
    required this.countLabel,
    required this.defaultIcon,
    required this.primaryColor,
    required this.emptyStateMessage,
    required this.loadingMessage,
  });
}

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
  bool isLoading = true;
  late CategoryConfig config;
  
  List<CategoryItem> allItems = [];
  List<CategoryItem> popularItems = [];
  List<CategoryItem> newItems = [];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
    config = _getCategoryConfig(widget.categoryType);
    loadItems();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  CategoryConfig _getCategoryConfig(CategoryType type) {
    switch (type) {
      case CategoryType.technology:
        return CategoryConfig(
          name: 'Technology',
          countLabel: 'students',
          defaultIcon: Icons.computer,
          primaryColor: const Color(0xFF2196F3),
          emptyStateMessage: 'No tech courses found',
          loadingMessage: 'Loading technology courses...',
        );
      case CategoryType.science:
        return CategoryConfig(
          name: 'Science',
          countLabel: 'students',
          defaultIcon: Icons.science,
          primaryColor: const Color(0xFF4CAF50),
          emptyStateMessage: 'No science courses found',
          loadingMessage: 'Loading science courses...',
        );
      case CategoryType.art:
        return CategoryConfig(
          name: 'Art',
          countLabel: 'students',
          defaultIcon: Icons.palette,
          primaryColor: const Color(0xFF9C27B0),
          emptyStateMessage: 'No art courses found',
          loadingMessage: 'Loading art courses...',
        );
      case CategoryType.business:
        return CategoryConfig(
          name: 'Business',
          countLabel: 'students',
          defaultIcon: Icons.business_center,
          primaryColor: const Color(0xFFFF9800),
          emptyStateMessage: 'No business courses found',
          loadingMessage: 'Loading business courses...',
        );
      case CategoryType.languages:
        return CategoryConfig(
          name: 'Languages',
          countLabel: 'learners',
          defaultIcon: Icons.language,
          primaryColor: const Color(0xFF00BCD4),
          emptyStateMessage: 'No language courses found',
          loadingMessage: 'Loading language courses...',
        );
      case CategoryType.courses:
      default:
        return CategoryConfig(
          name: 'Courses',
          countLabel: 'students',
          defaultIcon: Icons.school,
          primaryColor: const Color(0xFF2196F3),
          emptyStateMessage: 'No courses found',
          loadingMessage: 'Loading courses...',
        );
    }
  }

  Future<void> loadItems() async {
    await Future.delayed(const Duration(seconds: 2));
    
    setState(() {
      allItems = _getCategoryData(widget.categoryType);
      popularItems = allItems.where((item) => item.rating >= 4.5).toList();
      newItems = allItems.where((item) => item.isNew).toList();
      isLoading = false;
    });
  }

  List<CategoryItem> _getCategoryData(CategoryType type) {
    switch (type) {
      case CategoryType.technology:
        return [
          CategoryItem(id: '1', title: 'Flutter Mobile Development', description: 'Build beautiful cross-platform apps', rating: 4.8, count: 1250, isNew: true, instructor: 'John Doe', duration: '12 hours', level: 'Beginner'),
          CategoryItem(id: '2', title: 'React Web Development', description: 'Modern web development with React', rating: 4.7, count: 890, isNew: false, instructor: 'Jane Smith', duration: '15 hours', level: 'Intermediate'),
          CategoryItem(id: '3', title: 'Machine Learning Basics', description: 'Introduction to AI and ML', rating: 4.9, count: 670, isNew: true, instructor: 'Dr. Wilson', duration: '20 hours', level: 'Advanced'),
          CategoryItem(id: '4', title: 'Cloud Computing AWS', description: 'Master cloud services', rating: 4.6, count: 540, isNew: false, instructor: 'Mike Johnson', duration: '18 hours', level: 'Intermediate'),
          CategoryItem(id: '5', title: 'Cybersecurity Fundamentals', description: 'Protect digital assets', rating: 4.5, count: 420, isNew: true, instructor: 'Sarah Connor', duration: '14 hours', level: 'Beginner'),
          CategoryItem(id: '6', title: 'DevOps Engineering', description: 'Streamline development operations', rating: 4.7, count: 380, isNew: false, instructor: 'Alex Brown', duration: '16 hours', level: 'Advanced'),
        ];
      case CategoryType.science:
        return [
          CategoryItem(id: '1', title: 'Quantum Physics Explained', description: 'Unravel quantum mysteries', rating: 4.9, count: 340, isNew: true, instructor: 'Dr. Einstein', duration: '25 hours', level: 'Advanced'),
          CategoryItem(id: '2', title: 'Human Biology', description: 'Explore the human body', rating: 4.6, count: 780, isNew: false, instructor: 'Dr. Watson', duration: '18 hours', level: 'Intermediate'),
          CategoryItem(id: '3', title: 'Organic Chemistry', description: 'Master chemical reactions', rating: 4.7, count: 520, isNew: true, instructor: 'Prof. Curie', duration: '22 hours', level: 'Advanced'),
          CategoryItem(id: '4', title: 'Astronomy Basics', description: 'Journey through space', rating: 4.8, count: 890, isNew: false, instructor: 'Dr. Sagan', duration: '16 hours', level: 'Beginner'),
          CategoryItem(id: '5', title: 'Environmental Science', description: 'Understanding our planet', rating: 4.5, count: 650, isNew: true, instructor: 'Dr. Green', duration: '20 hours', level: 'Intermediate'),
          CategoryItem(id: '6', title: 'Genetics & DNA', description: 'Decode life\'s blueprint', rating: 4.8, count: 450, isNew: false, instructor: 'Dr. Mendel', duration: '19 hours', level: 'Advanced'),
          CategoryItem(id: '7', title: 'Physics for Everyone', description: 'Physics made simple', rating: 4.4, count: 720, isNew: true, instructor: 'Prof. Newton', duration: '15 hours', level: 'Beginner'),
          CategoryItem(id: '8', title: 'Marine Biology', description: 'Explore ocean life', rating: 4.6, count: 380, isNew: false, instructor: 'Dr. Cousteau', duration: '17 hours', level: 'Intermediate'),
          CategoryItem(id: '9', title: 'Microbiology', description: 'World of microorganisms', rating: 4.7, count: 290, isNew: true, instructor: 'Dr. Pasteur', duration: '21 hours', level: 'Advanced'),
          CategoryItem(id: '10', title: 'Earth Sciences', description: 'Geology and earth processes', rating: 4.5, count: 410, isNew: false, instructor: 'Prof. Rock', duration: '18 hours', level: 'Intermediate'),
        ];
      case CategoryType.art:
        return [
          CategoryItem(id: '1', title: 'Digital Painting Mastery', description: 'Create stunning digital artworks', rating: 4.8, count: 2340, isNew: true, instructor: 'Lisa Art', duration: '14 hours', level: 'Intermediate'),
          CategoryItem(id: '2', title: 'Photography Fundamentals', description: 'Capture perfect moments', rating: 4.7, count: 1890, isNew: false, instructor: 'Mark Lens', duration: '12 hours', level: 'Beginner'),
          CategoryItem(id: '3', title: 'Watercolor Techniques', description: 'Traditional painting methods', rating: 4.6, count: 450, isNew: true, instructor: 'Anna Brush', duration: '16 hours', level: 'Beginner'),
          CategoryItem(id: '4', title: '3D Modeling & Animation', description: 'Bring your imagination to life', rating: 4.9, count: 680, isNew: false, instructor: 'Tom Vertex', duration: '24 hours', level: 'Advanced'),
          CategoryItem(id: '5', title: 'Graphic Design Essentials', description: 'Design for digital and print', rating: 4.5, count: 1200, isNew: true, instructor: 'Creative Studio', duration: '18 hours', level: 'Intermediate'),
          CategoryItem(id: '6', title: 'Portrait Drawing', description: 'Master human features', rating: 4.7, count: 340, isNew: false, instructor: 'Da Vinci School', duration: '20 hours', level: 'Intermediate'),
          CategoryItem(id: '7', title: 'Abstract Art Creation', description: 'Express through abstraction', rating: 4.4, count: 280, isNew: true, instructor: 'Modern Art Co', duration: '15 hours', level: 'Beginner'),
          CategoryItem(id: '8', title: 'Sculpture Basics', description: 'Shape your creativity', rating: 4.6, count: 190, isNew: false, instructor: 'Stone Master', duration: '22 hours', level: 'Advanced'),
        ];
      case CategoryType.business:
        return [
          CategoryItem(id: '1', title: 'Startup Fundamentals', description: 'Build your business from scratch', rating: 4.6, count: 980, isNew: true, instructor: 'Entrepreneur Hub', duration: '16 hours', level: 'Beginner'),
          CategoryItem(id: '2', title: 'Digital Marketing Strategy', description: 'Master online marketing', rating: 4.8, count: 1450, isNew: false, instructor: 'Marketing Pro', duration: '18 hours', level: 'Intermediate'),
          CategoryItem(id: '3', title: 'Financial Planning', description: 'Business financial management', rating: 4.5, count: 720, isNew: true, instructor: 'Finance Expert', duration: '14 hours', level: 'Intermediate'),
          CategoryItem(id: '4', title: 'Leadership & Management', description: 'Lead teams effectively', rating: 4.7, count: 890, isNew: false, instructor: 'Leader Academy', duration: '20 hours', level: 'Advanced'),
          CategoryItem(id: '5', title: 'E-commerce Mastery', description: 'Build successful online stores', rating: 4.9, count: 1200, isNew: true, instructor: 'E-com Guru', duration: '22 hours', level: 'Intermediate'),
          CategoryItem(id: '6', title: 'Project Management', description: 'Deliver projects on time', rating: 4.6, count: 650, isNew: false, instructor: 'PM Institute', duration: '16 hours', level: 'Intermediate'),
          CategoryItem(id: '7', title: 'Sales & Negotiation', description: 'Master the art of selling', rating: 4.7, count: 540, isNew: true, instructor: 'Sales Master', duration: '12 hours', level: 'Beginner'),
          CategoryItem(id: '8', title: 'Business Analytics', description: 'Data-driven decisions', rating: 4.8, count: 780, isNew: false, instructor: 'Data Pro', duration: '24 hours', level: 'Advanced'),
          CategoryItem(id: '9', title: 'Customer Service Excellence', description: 'Delight your customers', rating: 4.4, count: 320, isNew: true, instructor: 'Service Star', duration: '10 hours', level: 'Beginner'),
          CategoryItem(id: '10', title: 'Supply Chain Management', description: 'Optimize your operations', rating: 4.6, count: 410, isNew: false, instructor: 'Supply Expert', duration: '18 hours', level: 'Advanced'),
          CategoryItem(id: '11', title: 'Brand Building', description: 'Create memorable brands', rating: 4.7, count: 590, isNew: true, instructor: 'Brand Guru', duration: '15 hours', level: 'Intermediate'),
          CategoryItem(id: '12', title: 'Investment Strategies', description: 'Grow your wealth', rating: 4.8, count: 680, isNew: false, instructor: 'Investment Pro', duration: '20 hours', level: 'Advanced'),
          CategoryItem(id: '13', title: 'Human Resources', description: 'Manage people effectively', rating: 4.5, count: 450, isNew: true, instructor: 'HR Specialist', duration: '16 hours', level: 'Intermediate'),
          CategoryItem(id: '14', title: 'Risk Management', description: 'Protect your business', rating: 4.6, count: 290, isNew: false, instructor: 'Risk Expert', duration: '14 hours', level: 'Advanced'),
          CategoryItem(id: '15', title: 'Business Communication', description: 'Communicate with impact', rating: 4.4, count: 380, isNew: true, instructor: 'Comm Coach', duration: '12 hours', level: 'Beginner'),
        ];
      case CategoryType.languages:
        return [
          CategoryItem(id: '1', title: 'Spanish for Beginners', description: 'Start speaking Spanish today', rating: 4.7, count: 2100, isNew: true, instructor: 'Maria Rodriguez', duration: '30 hours', level: 'Beginner'),
          CategoryItem(id: '2', title: 'French Conversation', description: 'Improve your French speaking', rating: 4.5, count: 1340, isNew: false, instructor: 'Pierre Dubois', duration: '25 hours', level: 'Intermediate'),
          CategoryItem(id: '3', title: 'Japanese Complete Course', description: 'Master Japanese language', rating: 4.8, count: 890, isNew: true, instructor: 'Yuki Tanaka', duration: '40 hours', level: 'Beginner'),
          CategoryItem(id: '4', title: 'German Grammar Mastery', description: 'Perfect your German skills', rating: 4.6, count: 560, isNew: false, instructor: 'Hans Mueller', duration: '28 hours', level: 'Intermediate'),
          CategoryItem(id: '5', title: 'Mandarin Chinese', description: 'Learn the world\'s most spoken language', rating: 4.9, count: 780, isNew: true, instructor: 'Li Wei', duration: '35 hours', level: 'Beginner'),
          CategoryItem(id: '6', title: 'Italian Culture & Language', description: 'Immerse in Italian culture', rating: 4.7, count: 450, isNew: false, instructor: 'Giuseppe Rossi', duration: '32 hours', level: 'Intermediate'),
        ];
      case CategoryType.courses:
      default:
        return [
          CategoryItem(id: '1', title: 'Flutter Basics', description: 'Learn Flutter from scratch', rating: 4.5, count: 120, isNew: false, instructor: 'Tech Teacher', duration: '15 hours', level: 'Beginner'),
          CategoryItem(id: '2', title: 'Advanced Flutter', description: 'Master Flutter development', rating: 4.8, count: 89, isNew: true, instructor: 'Flutter Pro', duration: '25 hours', level: 'Advanced'),
          CategoryItem(id: '3', title: 'Dart Programming', description: 'Complete Dart course', rating: 4.3, count: 156, isNew: false, instructor: 'Code Master', duration: '12 hours', level: 'Intermediate'),
        ];
    }
  }

  Future<void> onRefresh() async {
    setState(() {
      isLoading = true;
    });
    await loadItems();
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
          labelColor: config.primaryColor,
          unselectedLabelColor: Colors.grey,
          indicatorColor: config.primaryColor,
          indicatorWeight: 3,
          tabs: [
            Tab(text: "All (${allItems.length})"),
            Tab(text: "Popular (${popularItems.length})"),
            Tab(text: "New (${newItems.length})"),
          ],
        ),
      ),
      
      body: isLoading ? _buildLoadingScreen() : _buildTabContent(),
    );
  }

  Widget _buildLoadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: config.primaryColor),
          const SizedBox(height: 16),
          Text(
            config.loadingMessage,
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
        _buildItemList(allItems, "All ${config.name}"),
        _buildItemList(popularItems, "Popular ${config.name}"),
        _buildItemList(newItems, "New ${config.name}"),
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
            config.defaultIcon,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            config.emptyStateMessage,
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
              backgroundColor: config.primaryColor,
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
                      color: config.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: item.imageUrl != null 
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            item.imageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Icon(
                              config.defaultIcon,
                              color: config.primaryColor,
                              size: 35,
                            ),
                          ),
                        )
                      : Icon(
                          config.defaultIcon,
                          color: config.primaryColor,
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
                        "${item.count} ${config.countLabel}",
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
                        backgroundColor: config.primaryColor,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: config.primaryColor,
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