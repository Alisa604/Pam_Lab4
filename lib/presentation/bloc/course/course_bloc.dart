import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/fetch_course_details_usecase.dart';
import '../../../domain/usecases/search_courses_usecase.dart';
import 'course_event.dart';
import 'course_state.dart';

class CourseBloc extends Bloc<CourseEvent, CourseState> {
  final FetchCourseDetailsUseCase _fetchDetails;
  final SearchCoursesUseCase _searchCourses;

  CourseBloc({required FetchCourseDetailsUseCase fetchDetails, required SearchCoursesUseCase searchCourses})
      : _fetchDetails = fetchDetails,
        _searchCourses = searchCourses,
        super(const CourseInitial()) {
    on<FetchCourseDetailsEvent>(_onFetchCourseDetails);
    on<RefreshCourseDetailsEvent>(_onRefreshCourseDetails);
    on<SearchCoursesEvent>(_onSearchCourses);
  }

  Future<void> _onFetchCourseDetails(
    FetchCourseDetailsEvent event,
    Emitter<CourseState> emit,
  ) async {
    emit(const CourseLoading());
    try {
      final details = await _fetchDetails.call(event.courseId);
      emit(CourseLoaded(details: details));
    } catch (e) {
      emit(CourseError(message: e.toString()));
    }
  }

  Future<void> _onRefreshCourseDetails(
    RefreshCourseDetailsEvent event,
    Emitter<CourseState> emit,
  ) async {
    try {
      final details = await _fetchDetails.call(event.courseId);
      emit(CourseLoaded(details: details));
    } catch (e) {
      emit(CourseError(message: e.toString()));
    }
  }

  Future<void> _onSearchCourses(
    SearchCoursesEvent event,
    Emitter<CourseState> emit,
  ) async {
    try {
      final courses = await _searchCourses.call(event.query);
      emit(SearchLoaded(courses: courses));
    } catch (e) {
      emit(SearchError(message: e.toString()));
    }
  }
}
