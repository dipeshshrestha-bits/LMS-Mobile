// services/category_service.dart

import 'package:lms_mobile/model/category_item_model.dart';
import 'package:lms_mobile/model/course_category.dart' hide CategoryItem;

class CategoryService {
  // This would typically make API calls to a backend
  // For demo purposes, we're returning mock data
  
  Future<List<CategoryItem>> getCategoryItems(CategoryType type) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    return _getMockData(type);
  }

  // Mock data - in a real app, this would come from an API
  List<CategoryItem> _getMockData(CategoryType type) {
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
        ];

      case CategoryType.courses:
      default:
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
        ];
    }
  }
}