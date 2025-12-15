import '../entities/course.dart';
import '../repositories/course_repository.dart';

class SearchCoursesUseCase {
  final CourseRepository repository;

  SearchCoursesUseCase({required this.repository});

  Future<List<Course>> call(String query) async {
    return await repository.searchCourses(query);
  }
}
