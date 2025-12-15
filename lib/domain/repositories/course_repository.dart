import '../entities/course_details.dart';
import '../entities/course.dart';

abstract class CourseRepository {
  Future<CourseDetails> fetchCourseDetails(String courseId);
  Future<List<Course>> searchCourses(String query);
}
