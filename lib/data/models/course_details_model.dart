import '../../domain/entities/course_details.dart';
import 'course_model.dart';

class InstructorModel {
  final String name;
  final String title;
  final String bio;
  final String image;

  InstructorModel({required this.name, required this.title, required this.bio, required this.image});

  factory InstructorModel.fromJson(Map<String, dynamic> json) {
    return InstructorModel(
      name: json['name'] as String? ?? '',
      title: json['title'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );
  }

  Instructor toEntity() => Instructor(name: name, title: title, bio: bio, image: image);
}

class LessonModel {
  final String id;
  final String title;
  final String duration;
  final bool isPreview;

  LessonModel({required this.id, required this.title, required this.duration, required this.isPreview});

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      duration: json['duration'] as String? ?? '',
      isPreview: json['isPreview'] as bool? ?? false,
    );
  }

  Lesson toEntity() => Lesson(id: id, title: title, duration: duration, isPreview: isPreview);
}

class CourseDetailsInfoModel {
  final String lectures;
  final String learningTime;
  final String certification;

  CourseDetailsInfoModel({required this.lectures, required this.learningTime, required this.certification});

  factory CourseDetailsInfoModel.fromJson(Map<String, dynamic> json) {
    return CourseDetailsInfoModel(
      lectures: json['lectures'] as String? ?? '',
      learningTime: json['learningTime'] as String? ?? '',
      certification: json['certification'] as String? ?? '',
    );
  }

  CourseDetailsInfo toEntity() => CourseDetailsInfo(lectures: lectures, learningTime: learningTime, certification: certification);
}

class CourseDetailsModel {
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
  final CourseDetailsInfoModel courseDetails;
  final InstructorModel instructor;
  final List<LessonModel> lessons;
  final List<CourseModel> relatedCourses;

  CourseDetailsModel({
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

  factory CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    final course = json['course'] ?? json;

    return CourseDetailsModel(
      id: course['id'] as String? ?? '',
      title: course['title'] as String? ?? '',
      institute: course['institute'] as String? ?? '',
      price: (course['price'] as num?)?.toInt() ?? 0,
      currency: course['currency'] as String? ?? '',
      enrolledStudents: (course['enrolledStudents'] as num?)?.toInt() ?? 0,
      rating: (course['rating'] as num?)?.toDouble() ?? 0.0,
      lectures: (course['lectures'] as num?)?.toInt() ?? 0,
      duration: course['duration'] as String? ?? '',
      certification: course['certification'] as String? ?? '',
      thumbnail: course['thumbnail'] as String? ?? (course['image'] as String? ?? ''),
      previewVideo: course['previewVideo'] as String? ?? '',
      description: course['description'] as String? ?? '',
      skills: (course['skills'] as List?)?.map((e) => e.toString()).toList() ?? [],
      courseDetails: CourseDetailsInfoModel.fromJson(course['courseDetails'] ?? {}),
      instructor: InstructorModel.fromJson(course['instructor'] ?? {}),
      lessons: (course['lessons'] as List?)?.map((e) => LessonModel.fromJson(e as Map<String,dynamic>)).toList() ?? [],
      relatedCourses: (course['relatedCourses'] as List?)?.map((e) => CourseModel.fromJson(e as Map<String,dynamic>)).toList() ?? [],
    );
  }

  CourseDetails toEntity() => CourseDetails(
        id: id,
        title: title,
        institute: institute,
        price: price,
        currency: currency,
        enrolledStudents: enrolledStudents,
        rating: rating,
        lectures: lectures,
        duration: duration,
        certification: certification,
        thumbnail: thumbnail,
        previewVideo: previewVideo,
        description: description,
        skills: skills,
        courseDetails: courseDetails.toEntity(),
        instructor: instructor.toEntity(),
        lessons: lessons.map((e) => e.toEntity()).toList(),
        relatedCourses: relatedCourses.map((e) => e.toEntity()).toList(),
      );
}
