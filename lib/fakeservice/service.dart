import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:endpointsaas/base/base_class.dart';
import 'package:http/http.dart' as http;

class AppService implements ApiBaseService {
  Future<int> generateOTP() {
    Random otp = Random();
    String otpValue = "";
    for (var i = 0; i < 6; i++) {
      otpValue += otp.nextInt(9).toString();
    }
    return Future.delayed(Duration(seconds: 3), () => int.tryParse(otpValue)!);
  }

  @override
  Future<T> get<T>(
    String endpoint, {
    required T Function(Map<String, dynamic>) fromJson,
    required Map<String, String>? headers,
  }) async {
    try {
      final response = await http.get(
        Uri.parse(endpoint),
        headers: headers,
      );
      final statusCode = response.statusCode;
      if (statusCode == 200 || statusCode == 201) {
        final json = jsonDecode(response.body);
        print('GET Success ($statusCode): $json');
        return fromJson(json);
      } else {
        print('GET Error ($statusCode): ${response.body}');
        throw Exception('Server Error: $statusCode - ${response.body}');
      }
    } on HttpException catch (e) {
      throw Exception(e.message);
    } on FormatException catch (e) {
      throw Exception(e.message);
    } on SocketException catch (e){
      throw Exception(e.message);
    }
  }

  @override
  Future<T> post<T>(
    String endpoint,
    Map<String, dynamic> body, {
    required T Function(Map<String, dynamic>) fromJson,
    required Map<String, String>? headers,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(endpoint),
        body: jsonEncode(body),
        headers: headers,
      );
      final statusCode = response.statusCode;
      if (statusCode == 200 || statusCode == 201) {
        final json = jsonDecode(response.body);
        print("data: $json");
        return fromJson(json);
      } else {
        throw Exception('Server Error: $statusCode');
      }
    } on HttpException catch (e) {
      throw Exception(e.message);
    } on FormatException catch (e) {
      throw Exception(e.message);
    } on SocketException catch (e){
      throw Exception(e.message);
    }
  }
}
