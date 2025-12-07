import 'package:dio/dio.dart';

import '../model/user_model.dart';

class UsersRepository {
  final Dio dio;

  UsersRepository(this.dio);

  Future<PaginatedUsers> fetchUsers({required int page}) async {
    final res = await dio.get(
      'https://reqres.in/api/users',
      queryParameters: {'page': page, "per_page": 10},
      options: Options(
        headers: {'x-api-key': 'reqres_6ca80487290b4bb68326ef9cf8ef7ddb'},
      ),
    );
    return PaginatedUsers.fromJson(res.data as Map<String, dynamic>);
  }
}
