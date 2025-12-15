import 'package:equatable/equatable.dart';
import '../../../domain/entities/course_details.dart';
import '../../../domain/entities/course.dart';

abstract class CourseState extends Equatable {
  const CourseState();

  @override
  List<Object> get props => [];
}

class CourseInitial extends CourseState {
  const CourseInitial();

  @override
  List<Object> get props => [];
}

class CourseLoading extends CourseState {
  const CourseLoading();

  @override
  List<Object> get props => [];
}

class CourseLoaded extends CourseState {
  final CourseDetails details;

  const CourseLoaded({required this.details});

  @override
  List<Object> get props => [details];
}

class CourseError extends CourseState {
  final String message;

  const CourseError({required this.message});

  @override
  List<Object> get props => [message];
}

class SearchLoaded extends CourseState {
  final List<Course> courses;

  const SearchLoaded({required this.courses});

  @override
  List<Object> get props => [courses];
}

class SearchError extends CourseState {
  final String message;

  const SearchError({required this.message});

  @override
  List<Object> get props => [message];
}
