import '../../domain/entities/course_details.dart';
import '../../domain/entities/course.dart';
import '../../domain/repositories/course_repository.dart';
import '../datasources/api_client.dart';
import '../models/course_details_model.dart';
import '../models/home_model.dart';

class CourseRepositoryImpl implements CourseRepository {
  final ApiClient client;

  CourseRepositoryImpl({required this.client});

  @override
  Future<CourseDetails> fetchCourseDetails(String courseId) async {
    final json = await client.fetchCourseDetailsJson(courseId);
    final model = CourseDetailsModel.fromJson(json);
    return model.toEntity();
  }

  @override
  Future<List<Course>> searchCourses(String query) async {
    final homeJson = await client.fetchHomeJson();
    final homeModel = HomeModel.fromJson(homeJson);
    final home = homeModel.toEntity();

    final lists = [home.continueWatching, home.suggestions, home.topCourses];
    final results = <Course>[];
    for (var list in lists) {
      for (var c in list) {
        if (c.title.toLowerCase().contains(query.toLowerCase())) results.add(c);
      }
    }
    return results;
  }
}
