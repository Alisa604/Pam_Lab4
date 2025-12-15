import 'package:equatable/equatable.dart';

abstract class CourseEvent extends Equatable {
  const CourseEvent();

  @override
  List<Object> get props => [];
}

class FetchCourseDetailsEvent extends CourseEvent {
  final String courseId;

  const FetchCourseDetailsEvent({required this.courseId});

  @override
  List<Object> get props => [courseId];
}

class RefreshCourseDetailsEvent extends CourseEvent {
  final String courseId;

  const RefreshCourseDetailsEvent({required this.courseId});

  @override
  List<Object> get props => [courseId];
}

class SearchCoursesEvent extends CourseEvent {
  final String query;

  const SearchCoursesEvent({required this.query});

  @override
  List<Object> get props => [query];
}
