import 'package:dio/dio.dart';

class ApiConstants {
  static const String baseUrl = "https://vcare.integration25.com/api";
  static const String login = "$baseUrl/auth/login";
  static const String register = "$baseUrl/auth/register";
  static const String home="$baseUrl/home/index";
  static const String allDoctors="$baseUrl/doctor/index";
  static const String spec="$baseUrl/specialization/index";
    static const String search="$baseUrl/doctor/doctor-search?name=Finn";
       static const String sign="$baseUrl/auth/logout";


  
}
class ApiHeaders {
  static Map<String, String> jsonHeaders = {
    "Content-Type": "application/json",
  };
}

class ApiService {

  final Dio dio;

  ApiService() : dio = Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            headers: ApiHeaders.jsonHeaders,
          ),
        );

  Future<Response> get({required String url,Options? options,Map<String,dynamic>?Query}) async {
    return await dio.get(url,options: options,queryParameters:Query );
  }

  Future<Response> post(String url, {dynamic data,Options?options}) async {
    return await dio.post(url, data: data,options: options);
  }
}