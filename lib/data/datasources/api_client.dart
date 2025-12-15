import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiClient {
  static const base = 'https://test-api-jlbn.onrender.com/v1';
  final http.Client client;

  ApiClient({http.Client? client}) : client = client ?? http.Client();

  Future<Map<String,dynamic>> fetchHomeJson() async {
    final uri = Uri.parse('$base/feed');
    final res = await client.get(uri);
    if (res.statusCode == 200) {
      return jsonDecode(res.body) as Map<String,dynamic>;
    }
    throw Exception('Failed to fetch home: ${res.statusCode}');
  }

  Future<Map<String,dynamic>> fetchCourseDetailsJson(String courseId) async {
    final uri = Uri.parse('$base/feed/details').replace(queryParameters: {'courseId': courseId});
    final res = await client.get(uri);
    if (res.statusCode == 200) {
      return jsonDecode(res.body) as Map<String,dynamic>;
    }
    throw Exception('Failed to fetch course details: ${res.statusCode}');
  }
}
