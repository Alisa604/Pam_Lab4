import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/bloc/home/home_bloc.dart';
import 'presentation/bloc/course/course_bloc.dart';
import 'presentation/screens/home_page.dart';
import 'data/datasources/api_client.dart';
import 'data/repositories/home_repository_impl.dart';
import 'data/repositories/course_repository_impl.dart';
import 'domain/usecases/fetch_home_usecase.dart';
import 'domain/usecases/fetch_course_details_usecase.dart';
import 'domain/usecases/search_courses_usecase.dart';

void main() {
  final apiClient = ApiClient();
  final homeRepo = HomeRepositoryImpl(client: apiClient);
  final courseRepo = CourseRepositoryImpl(client: apiClient);

  final fetchHome = FetchHomeUseCase(repository: homeRepo);
  final fetchCourseDetails = FetchCourseDetailsUseCase(repository: courseRepo);
  final searchCourses = SearchCoursesUseCase(repository: courseRepo);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => HomeBloc(fetchHomeUseCase: fetchHome)),
        BlocProvider(create: (context) => CourseBloc(fetchDetails: fetchCourseDetails, searchCourses: searchCourses)),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Learning App",
      theme: ThemeData(
        fontFamily: "Arial",
        primarySwatch: Colors.teal,
      ),
      home: const HomePage(),
    );
  }
}