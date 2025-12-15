import '../../domain/entities/home.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/api_client.dart';
import '../models/home_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  final ApiClient client;

  HomeRepositoryImpl({required this.client});

  @override
  Future<Home> fetchHome() async {
    final json = await client.fetchHomeJson();
    final model = HomeModel.fromJson(json);
    return model.toEntity();
  }
}
