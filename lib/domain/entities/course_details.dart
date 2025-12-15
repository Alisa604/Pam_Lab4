import 'course.dart';

class Instructor {
  final String name;
  final String title;
  final String bio;
  final String image;

  const Instructor({
    required this.name,
    required this.title,
    required this.bio,
    required this.image,
  });
}

class Lesson {
  final String id;
  final String title;
  final String duration;
  final bool isPreview;

  const Lesson({
    required this.id,
    required this.title,
    required this.duration,
    required this.isPreview,
  });
}

class CourseDetailsInfo {
  final String lectures;
  final String learningTime;
  final String certification;

  const CourseDetailsInfo({
    required this.lectures,
    required this.learningTime,
    required this.certification,
  });
}

class CourseDetails {
  final String id;
  final String title;
  final String institute;
  final int price;
  final String currency;
  final int enrolledStudents;
  final double rating;
  final int lectures;
  final String duration;
  final String certification;
  final String thumbnail;
  final String previewVideo;
  final String description;
  final List<String> skills;
  final CourseDetailsInfo courseDetails;
  final Instructor instructor;
  final List<Lesson> lessons;
  final List<Course> relatedCourses;

  const CourseDetails({
    required this.id,
    required this.title,
    required this.institute,
    required this.price,
    required this.currency,
    required this.enrolledStudents,
    required this.rating,
    required this.lectures,
    required this.duration,
    required this.certification,
    required this.thumbnail,
    required this.previewVideo,
    required this.description,
    required this.skills,
    required this.courseDetails,
    required this.instructor,
    required this.lessons,
    required this.relatedCourses,
  });
}
