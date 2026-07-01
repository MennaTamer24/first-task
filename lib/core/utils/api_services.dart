import 'package:dio/dio.dart';

class ApiServices {
  Dio dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com/'));

  Future<dynamic> get({required String endPoint}) async {
    final response = await dio.get(endPoint);
    return response.data;
  }
}
