import '../entities/home.dart';
import '../repositories/home_repository.dart';

class FetchHomeUseCase {
  final HomeRepository repository;

  FetchHomeUseCase({required this.repository});

  Future<Home> call() async {
    return await repository.fetchHome();
  }
}
