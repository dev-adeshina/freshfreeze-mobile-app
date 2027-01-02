/// Environment-specific API configuration.
///
/// The base URL is supplied through the environment and must never be
/// hardcoded. Defaults to a safe relative placeholder so no deployed
/// hostname is invented in source.
class ApiConfig {
  const ApiConfig({required this.baseUrl});

  final String baseUrl;

  String get apiBasePath => '$baseUrl/api/v1';

  static ApiConfig fromEnvironment(Map<String, String> env) {
    final url = env['API_BASE_URL'];
    if (url == null || url.trim().isEmpty) {
      throw const ApiConfigException('API_BASE_URL is not configured');
    }
    return ApiConfig(baseUrl: url.trim().replaceAll(RegExp(r'/+$'), ''));
  }

}

class ApiConfigException implements Exception {
  const ApiConfigException(this.message);
  final String message;
  @override
  String toString() => message;
}
