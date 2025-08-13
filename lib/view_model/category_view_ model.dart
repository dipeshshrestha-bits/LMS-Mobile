// category_viewmodel.dart
import 'package:flutter/material.dart';
import 'package:lms_mobile/model/course_category.dart';

class CategoryViewModel extends ChangeNotifier {
  bool _isLoading = true;
  CategoryConfig? _config;
  List<CategoryItem> _allItems = [];
  List<CategoryItem> _popularItems = [];
  List<CategoryItem> _newItems = [];
  bool _disposed = false; // Add disposal flag

  bool get isLoading => _isLoading;
  CategoryConfig get config => _config ?? _getDefaultConfig();
  List<CategoryItem> get allItems => _allItems;
  List<CategoryItem> get popularItems => _popularItems;
  List<CategoryItem> get newItems => _newItems;

  void initialize(CategoryType categoryType) {
    if (_disposed) return; // Check disposal

    _config = _getCategoryConfig(categoryType);

    _isLoading = true;
    _safeNotifyListeners();

    loadItems(categoryType);
  }

  Future<void> loadItems(CategoryType categoryType) async {
    if (_disposed) return;

    _isLoading = true;
    _safeNotifyListeners(); 

    await Future.delayed(const Duration(seconds: 2));

    if (_disposed) return; 

    _allItems = _getCategoryData(categoryType);
    _popularItems = _allItems.where((item) => item.rating >= 4.5).toList();
    _newItems = _allItems.where((item) => item.isNew).toList();

    _isLoading = false;
    _safeNotifyListeners(); 
  }

  Future<void> onRefresh(CategoryType categoryType) async {
    if (_disposed) return; 
    await loadItems(categoryType);
  }

  Future<void> changeCategory(CategoryType newCategoryType) async {
    if (_disposed) return;
    _config = _getCategoryConfig(newCategoryType);
    await loadItems(newCategoryType);
  }

  void _safeNotifyListeners() {
    if (!_disposed && hasListeners) {
      notifyListeners();
    }
  }

  CategoryConfig _getDefaultConfig() {
    return CategoryConfig(
      name: 'Courses',
      countLabel: 'students',
      defaultIcon: Icons.school,
      primaryColor: const Color(0xFF2196F3),
      emptyStateMessage: 'No courses found',
      loadingMessage: 'Loading courses...',
    );
  }

  @override
  void dispose() {
    _disposed = true;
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

  List<CategoryItem> _getCategoryData(CategoryType type) {
    switch (type) {
      case CategoryType.technology:
        return [
          CategoryItem(
            id: '1',
            title: 'Flutter Mobile Development',
            description: 'Build beautiful cross-platform apps',
            rating: 4.8,
            count: 1250,
            isNew: true,
            instructor: 'John Doe',
            duration: '12 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '2',
            title: 'React Web Development',
            description: 'Modern web development with React',
            rating: 4.7,
            count: 890,
            isNew: false,
            instructor: 'Jane Smith',
            duration: '15 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '3',
            title: 'Machine Learning Basics',
            description: 'Introduction to AI and ML',
            rating: 4.9,
            count: 670,
            isNew: true,
            instructor: 'Dr. Wilson',
            duration: '20 hours',
            level: 'Advanced',
          ),
          CategoryItem(
            id: '4',
            title: 'Cloud Computing AWS',
            description: 'Master cloud services',
            rating: 4.6,
            count: 540,
            isNew: false,
            instructor: 'Mike Johnson',
            duration: '18 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '5',
            title: 'Cybersecurity Fundamentals',
            description: 'Protect digital assets',
            rating: 4.5,
            count: 420,
            isNew: true,
            instructor: 'Sarah Connor',
            duration: '14 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '6',
            title: 'DevOps Engineering',
            description: 'Streamline development operations',
            rating: 4.7,
            count: 380,
            isNew: false,
            instructor: 'Alex Brown',
            duration: '16 hours',
            level: 'Advanced',
          ),
        ];
      case CategoryType.science:
        return [
          CategoryItem(
            id: '1',
            title: 'Quantum Physics Explained',
            description: 'Unravel quantum mysteries',
            rating: 4.9,
            count: 340,
            isNew: true,
            instructor: 'Dr. Einstein',
            duration: '25 hours',
            level: 'Advanced',
          ),
          CategoryItem(
            id: '2',
            title: 'Human Biology',
            description: 'Explore the human body',
            rating: 4.6,
            count: 780,
            isNew: false,
            instructor: 'Dr. Watson',
            duration: '18 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '3',
            title: 'Organic Chemistry',
            description: 'Master chemical reactions',
            rating: 4.7,
            count: 520,
            isNew: true,
            instructor: 'Prof. Curie',
            duration: '22 hours',
            level: 'Advanced',
          ),
          CategoryItem(
            id: '4',
            title: 'Astronomy Basics',
            description: 'Journey through space',
            rating: 4.8,
            count: 890,
            isNew: false,
            instructor: 'Dr. Sagan',
            duration: '16 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '5',
            title: 'Environmental Science',
            description: 'Understanding our planet',
            rating: 4.5,
            count: 650,
            isNew: true,
            instructor: 'Dr. Green',
            duration: '20 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '6',
            title: 'Genetics & DNA',
            description: 'Decode life\'s blueprint',
            rating: 4.8,
            count: 450,
            isNew: false,
            instructor: 'Dr. Mendel',
            duration: '19 hours',
            level: 'Advanced',
          ),
          CategoryItem(
            id: '7',
            title: 'Physics for Everyone',
            description: 'Physics made simple',
            rating: 4.4,
            count: 720,
            isNew: true,
            instructor: 'Prof. Newton',
            duration: '15 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '8',
            title: 'Marine Biology',
            description: 'Explore ocean life',
            rating: 4.6,
            count: 380,
            isNew: false,
            instructor: 'Dr. Cousteau',
            duration: '17 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '9',
            title: 'Microbiology',
            description: 'World of microorganisms',
            rating: 4.7,
            count: 290,
            isNew: true,
            instructor: 'Dr. Pasteur',
            duration: '21 hours',
            level: 'Advanced',
          ),
          CategoryItem(
            id: '10',
            title: 'Earth Sciences',
            description: 'Geology and earth processes',
            rating: 4.5,
            count: 410,
            isNew: false,
            instructor: 'Prof. Rock',
            duration: '18 hours',
            level: 'Intermediate',
          ),
        ];
      case CategoryType.art:
        return [
          CategoryItem(
            id: '1',
            title: 'Digital Painting Mastery',
            description: 'Create stunning digital artworks',
            rating: 4.8,
            count: 2340,
            isNew: true,
            instructor: 'Lisa Art',
            duration: '14 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '2',
            title: 'Photography Fundamentals',
            description: 'Capture perfect moments',
            rating: 4.7,
            count: 1890,
            isNew: false,
            instructor: 'Mark Lens',
            duration: '12 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '3',
            title: 'Watercolor Techniques',
            description: 'Traditional painting methods',
            rating: 4.6,
            count: 450,
            isNew: true,
            instructor: 'Anna Brush',
            duration: '16 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '4',
            title: '3D Modeling & Animation',
            description: 'Bring your imagination to life',
            rating: 4.9,
            count: 680,
            isNew: false,
            instructor: 'Tom Vertex',
            duration: '24 hours',
            level: 'Advanced',
          ),
          CategoryItem(
            id: '5',
            title: 'Graphic Design Essentials',
            description: 'Design for digital and print',
            rating: 4.5,
            count: 1200,
            isNew: true,
            instructor: 'Creative Studio',
            duration: '18 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '6',
            title: 'Portrait Drawing',
            description: 'Master human features',
            rating: 4.7,
            count: 340,
            isNew: false,
            instructor: 'Da Vinci School',
            duration: '20 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '7',
            title: 'Abstract Art Creation',
            description: 'Express through abstraction',
            rating: 4.4,
            count: 280,
            isNew: true,
            instructor: 'Modern Art Co',
            duration: '15 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '8',
            title: 'Sculpture Basics',
            description: 'Shape your creativity',
            rating: 4.6,
            count: 190,
            isNew: false,
            instructor: 'Stone Master',
            duration: '22 hours',
            level: 'Advanced',
          ),
        ];
      case CategoryType.business:
        return [
          CategoryItem(
            id: '1',
            title: 'Startup Fundamentals',
            description: 'Build your business from scratch',
            rating: 4.6,
            count: 980,
            isNew: true,
            instructor: 'Entrepreneur Hub',
            duration: '16 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '2',
            title: 'Digital Marketing Strategy',
            description: 'Master online marketing',
            rating: 4.8,
            count: 1450,
            isNew: false,
            instructor: 'Marketing Pro',
            duration: '18 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '3',
            title: 'Financial Planning',
            description: 'Business financial management',
            rating: 4.5,
            count: 720,
            isNew: true,
            instructor: 'Finance Expert',
            duration: '14 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '4',
            title: 'Leadership & Management',
            description: 'Lead teams effectively',
            rating: 4.7,
            count: 890,
            isNew: false,
            instructor: 'Leader Academy',
            duration: '20 hours',
            level: 'Advanced',
          ),
          CategoryItem(
            id: '5',
            title: 'E-commerce Mastery',
            description: 'Build successful online stores',
            rating: 4.9,
            count: 1200,
            isNew: true,
            instructor: 'E-com Guru',
            duration: '22 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '6',
            title: 'Project Management',
            description: 'Deliver projects on time',
            rating: 4.6,
            count: 650,
            isNew: false,
            instructor: 'PM Institute',
            duration: '16 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '7',
            title: 'Sales & Negotiation',
            description: 'Master the art of selling',
            rating: 4.7,
            count: 540,
            isNew: true,
            instructor: 'Sales Master',
            duration: '12 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '8',
            title: 'Business Analytics',
            description: 'Data-driven decisions',
            rating: 4.8,
            count: 780,
            isNew: false,
            instructor: 'Data Pro',
            duration: '24 hours',
            level: 'Advanced',
          ),
          CategoryItem(
            id: '9',
            title: 'Customer Service Excellence',
            description: 'Delight your customers',
            rating: 4.4,
            count: 320,
            isNew: true,
            instructor: 'Service Star',
            duration: '10 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '10',
            title: 'Supply Chain Management',
            description: 'Optimize your operations',
            rating: 4.6,
            count: 410,
            isNew: false,
            instructor: 'Supply Expert',
            duration: '18 hours',
            level: 'Advanced',
          ),
          CategoryItem(
            id: '11',
            title: 'Brand Building',
            description: 'Create memorable brands',
            rating: 4.7,
            count: 590,
            isNew: true,
            instructor: 'Brand Guru',
            duration: '15 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '12',
            title: 'Investment Strategies',
            description: 'Grow your wealth',
            rating: 4.8,
            count: 680,
            isNew: false,
            instructor: 'Investment Pro',
            duration: '20 hours',
            level: 'Advanced',
          ),
          CategoryItem(
            id: '13',
            title: 'Human Resources',
            description: 'Manage people effectively',
            rating: 4.5,
            count: 450,
            isNew: true,
            instructor: 'HR Specialist',
            duration: '16 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '14',
            title: 'Risk Management',
            description: 'Protect your business',
            rating: 4.6,
            count: 290,
            isNew: false,
            instructor: 'Risk Expert',
            duration: '14 hours',
            level: 'Advanced',
          ),
          CategoryItem(
            id: '15',
            title: 'Business Communication',
            description: 'Communicate with impact',
            rating: 4.4,
            count: 380,
            isNew: true,
            instructor: 'Comm Coach',
            duration: '12 hours',
            level: 'Beginner',
          ),
        ];
      case CategoryType.languages:
        return [
          CategoryItem(
            id: '1',
            title: 'Spanish for Beginners',
            description: 'Start speaking Spanish today',
            rating: 4.7,
            count: 2100,
            isNew: true,
            instructor: 'Maria Rodriguez',
            duration: '30 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '2',
            title: 'French Conversation',
            description: 'Improve your French speaking',
            rating: 4.5,
            count: 1340,
            isNew: false,
            instructor: 'Pierre Dubois',
            duration: '25 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '3',
            title: 'Japanese Complete Course',
            description: 'Master Japanese language',
            rating: 4.8,
            count: 890,
            isNew: true,
            instructor: 'Yuki Tanaka',
            duration: '40 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '4',
            title: 'German Grammar Mastery',
            description: 'Perfect your German skills',
            rating: 4.6,
            count: 560,
            isNew: false,
            instructor: 'Hans Mueller',
            duration: '28 hours',
            level: 'Intermediate',
          ),
          CategoryItem(
            id: '5',
            title: 'Mandarin Chinese',
            description: 'Learn the world\'s most spoken language',
            rating: 4.9,
            count: 780,
            isNew: true,
            instructor: 'Li Wei',
            duration: '35 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '6',
            title: 'Italian Culture & Language',
            description: 'Immerse in Italian culture',
            rating: 4.7,
            count: 450,
            isNew: false,
            instructor: 'Giuseppe Rossi',
            duration: '32 hours',
            level: 'Intermediate',
          ),
        ];
      case CategoryType.courses:
        return [
          CategoryItem(
            id: '1',
            title: 'Flutter Basics',
            description: 'Learn Flutter from scratch',
            rating: 4.5,
            count: 120,
            isNew: false,
            instructor: 'Tech Teacher',
            duration: '15 hours',
            level: 'Beginner',
          ),
          CategoryItem(
            id: '2',
            title: 'Advanced Flutter',
            description: 'Master Flutter development',
            rating: 4.8,
            count: 89,
            isNew: true,
            instructor: 'Flutter Pro',
            duration: '25 hours',
            level: 'Advanced',
          ),
          CategoryItem(
            id: '3',
            title: 'Dart Programming',
            description: 'Complete Dart course',
            rating: 4.3,
            count: 156,
            isNew: false,
            instructor: 'Code Master',
            duration: '12 hours',
            level: 'Intermediate',
          ),
        ];
    }
  }
}
