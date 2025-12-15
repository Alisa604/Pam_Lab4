import 'user.dart';
import 'course.dart';
import 'category.dart';

class Home {
  final User user;
  final List<Course> continueWatching;
  final List<Category> categories;
  final List<Course> suggestions;
  final List<Course> topCourses;

  const Home({
    required this.user,
    required this.continueWatching,
    required this.categories,
    required this.suggestions,
    required this.topCourses,
  });
}
