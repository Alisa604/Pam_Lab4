import 'user_model.dart';
import 'course_model.dart';
import 'category_model.dart';
import '../../domain/entities/home.dart';

class HomeModel {
  final Map<String, dynamic> user;
  final List<dynamic> continueWatching;
  final List<dynamic> categories;
  final List<dynamic> suggestions;
  final List<dynamic> topCourses;

  HomeModel({
    required this.user,
    required this.continueWatching,
    required this.categories,
    required this.suggestions,
    required this.topCourses,
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? json;
    return HomeModel(
      user: data['user'] as Map<String,dynamic>? ?? {},
      continueWatching: data['continueWatching'] as List? ?? [],
      categories: data['categories'] as List? ?? [],
      suggestions: data['suggestions'] as List? ?? [],
      topCourses: data['topCourses'] as List? ?? [],
    );
  }

  Home toEntity() {
    final userModel = UserModel.fromJson(user);
    final continueWatchingEntities = continueWatching.map((e) => CourseModel.fromJson(e as Map<String,dynamic>).toEntity()).toList();
    final categoriesEntities = categories.map((e) => CategoryModel.fromJson(e as Map<String,dynamic>).toEntity()).toList();
    final suggestionEntities = suggestions.map((e) => CourseModel.fromJson(e as Map<String,dynamic>).toEntity()).toList();
    final topCoursesEntities = topCourses.map((e) => CourseModel.fromJson(e as Map<String,dynamic>).toEntity()).toList();

    return Home(
      user: userModel.toEntity(),
      continueWatching: continueWatchingEntities.cast(),
      categories: categoriesEntities.cast(),
      suggestions: suggestionEntities.cast(),
      topCourses: topCoursesEntities.cast(),
    );
  }
}
