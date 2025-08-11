import 'package:dio/dio.dart';

class DioClient {
  static final Dio dio = Dio(
    BaseOptions(baseUrl: 'http://10.10.1.190:8888/api/v1/'),
  );
}
