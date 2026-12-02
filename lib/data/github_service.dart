import 'package:dio/dio.dart';
import 'package:portfolio/data/model/github_user.dart';

class GithubService {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.github.com',
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ),
  );
  Future<GithubUser> fetchApi() async {
    try {
      final response = await dio.get('/users/singhraj09293');
      if (response.statusCode == 200) {
        return GithubUser.fromMap(response.data);
      } else {
        throw Exception('failed to load Github ${response.statusCode}!');
      }
    } on DioException catch (e) {
      throw Exception('Network error $e');
    }
  }
}
