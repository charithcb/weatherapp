import 'package:dio/dio.dart';

class ApiClient {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://api.openweathermap.org/",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      queryParameters: {
        "appid": "bc9edc7a8d0eddf742329a8306b285f1",
        "units": "metric",
      },
    ),
  );
}


