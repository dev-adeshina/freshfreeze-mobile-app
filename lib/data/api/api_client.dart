import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_config.dart';
import 'api_failure.dart';

/// Single shared HTTP client used by repositories.
///
/// Token injection is optional and isolated to this boundary; token storage
/// belongs to 003.002.
class ApiClient {
  ApiClient({
    required this.config,
    http.Client? client,
    this.timeout = const Duration(seconds: 15),
    this.onSensitiveLog,
  })  : _http = client ?? http.Client();

  final ApiConfig config;
  final http.Client _http;
  final Duration timeout;
  final void Function(String message)? onSensitiveLog;
  String? _bearerToken;

  /// Injects the bearer token for protected routes. Public requests remain
  /// token-free.
  void setAuthToken(String? token) => _bearerToken = token;

  Uri _uri(String path) {
    final cleanPath = path.startsWith('/') ? path.substring(1) : path;
    return Uri.parse('${config.apiBasePath}/$cleanPath');
  }

  Map<String, String> _headers({Map<String, String>? extra}) {
    final headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      ...?extra,
    };
    final token = _bearerToken;
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  void _logSensitive(String message) {
    // Never log tokens, headers, secrets or stack traces.
    onSensitiveLog?.call(message);
  }

  Future<dynamic> get(String path, {Map<String, String>? query, Map<String, String>? headers}) =>
      _send('GET', path, query: query, headers: headers);

  Future<dynamic> post(
    String path, {
    Object? body,
    Map<String, String>? query,
    Map<String, String>? headers,
  }) =>
      _send('POST', path, payload: body, query: query, headers: headers);

  Future<dynamic> put(
    String path, {
    Object? body,
    Map<String, String>? query,
    Map<String, String>? headers,
  }) =>
      _send('PUT', path, payload: body, query: query, headers: headers);

  Future<dynamic> delete(
    String path, {
    Map<String, String>? query,
    Map<String, String>? headers,
  }) =>
      _send('DELETE', path, query: query, headers: headers);

  Future<dynamic> _send(
    String method,
    String path, {
    Object? payload,
    Map<String, String>? query,
    Map<String, String>? headers,
  }) async {
    final uri = _uri(path).replace(queryParameters: query);
    late http.Response response;
    try {
      final request = http.Request(method, uri)
        ..headers.addAll(_headers(extra: headers));
      if (payload != null) request.body = jsonEncode(payload);
      final streamed = await _http.send(request).timeout(timeout);
      final raw = await streamed.stream.toBytes();
      response = http.Response(utf8.decode(raw), streamed.statusCode);
    } on TimeoutException {
      throw const ApiTimeoutFailure();
    } on http.ClientException {
      _logSensitive('Network request failed for $method $path');
      throw const ApiNetworkFailure();
    }

    final parsed = _decode(response.body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return null;
      return parsed;
    }
    throw _mapFailure(response.statusCode, parsed);
  }

  dynamic _decode(String raw) {
    if (raw.isEmpty) return null;
    try {
      return jsonDecode(raw);
    } on FormatException {
      throw const ApiUnknownFailure('Unexpected response format.');
    }
  }

  ApiFailure _mapFailure(int status, dynamic body) {
    final map = body is Map ? body : const {};
    final message = map['message']?.toString();
    final rawErrors = map['errors'];
    final errors = <String, List<String>>{};
    if (rawErrors is Map) {
      rawErrors.forEach((key, value) {
        if (value is List) {
          errors[key.toString()] = value.map((e) => e.toString()).toList();
        } else if (value != null) {
          errors[key.toString()] = [value.toString()];
        }
      });
    }
    switch (status) {
      case 422:
        return ApiValidationFailure(message ?? 'Please check the form.', errors);
      case 401:
        return const ApiUnauthorizedFailure();
      case 403:
        return const ApiForbiddenFailure();
      case 404:
        return const ApiNotFoundFailure();
      case 429:
        return const ApiRateLimitedFailure();
      case 503:
        return const ApiUnavailableFailure();
      default:
        return ApiUnknownFailure();
    }
  }
}
