import '../entities/course_details.dart';
import '../repositories/course_repository.dart';

class FetchCourseDetailsUseCase {
  final CourseRepository repository;

  FetchCourseDetailsUseCase({required this.repository});

  Future<CourseDetails> call(String courseId) async {
    return await repository.fetchCourseDetails(courseId);
  }
}
