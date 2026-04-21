abstract class ApiBaseService {
  Future<T> get<T>(
    String endpoint, {
    required T Function(Map<String, dynamic>) fromJson,
    required Map<String, String>? headers,
  });
  Future<T> post<T>(
    String endpoint,
    Map<String, dynamic> body, {
    required T Function(Map<String, dynamic>) fromJson,
    required Map<String, String>? headers
  });
}
