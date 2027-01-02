import 'package:flutter/foundation.dart';

import '../../../../data/api/api_failure.dart';
import '../../../../data/api/auth_api.dart';
import '../../../../data/auth/secure_token_store.dart';

enum AuthSessionStatus {
  unknown,
  unauthenticated,
  authenticating,
  authenticated,
  restoring,
  failure,
}

class AuthSessionController extends ChangeNotifier {
  AuthSessionController({
    required this.api,
    required this.tokenStore,
  });

  final AuthApi api;
  final SecureTokenStore tokenStore;

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  AuthSessionStatus _status = AuthSessionStatus.unknown;
  String? _token;
  Map<String, dynamic>? _user;
  String? _errorMessage;
  bool _otpSent = false;
  String? _requestedPhone;

  AuthSessionStatus get status => _status;
  Map<String, dynamic>? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _status == AuthSessionStatus.authenticated;
  bool get otpSent => _otpSent;
  String? get requestedPhone => _requestedPhone;

  Future<void> restoreSession() async {
    final stored = await tokenStore.read();
    if (stored == null || stored.isEmpty) {
      _status = AuthSessionStatus.unauthenticated;
      _notify();
      return;
    }
    _status = AuthSessionStatus.restoring;
    _token = stored;
    api.setAuthToken(stored);
    _notify();
    try {
      final user = await api.me();
      _user = user;
      _status = AuthSessionStatus.authenticated;
    } on ApiUnauthorizedFailure {
      await _clearToken();
      _status = AuthSessionStatus.unauthenticated;
    } on ApiFailure catch (e) {
      await _clearToken();
      _errorMessage = e.message;
      _status = AuthSessionStatus.failure;
    }
    _notify();
  }

  Future<void> requestOtp(String phone) async {
    _requestedPhone = phone;
    _otpSent = false;
    _errorMessage = null;
    _status = AuthSessionStatus.authenticating;
    _notify();
    try {
      await api.requestOtp(phone);
      _otpSent = true;
      _status = AuthSessionStatus.unauthenticated;
    } on ApiFailure catch (e) {
      _errorMessage = e.message;
      _status = AuthSessionStatus.failure;
    }
    _notify();
  }

  Future<void> verifyOtp(String phone, String code, {String? deviceName}) async {
    _status = AuthSessionStatus.authenticating;
    _errorMessage = null;
    _notify();
    try {
      final result = await api.verifyOtp(phone, code, deviceName: deviceName);
      final token = _extractToken(result);
      if (token == null || token.isEmpty) {
        throw const ApiUnknownFailure('Authentication response did not include a token.');
      }
      _token = token;
      api.setAuthToken(token);
      await tokenStore.write(token);
      _user = _extractUser(result);
      _status = AuthSessionStatus.authenticated;
      _otpSent = false;
    } on ApiFailure catch (e) {
      _errorMessage = e.message;
      _status = AuthSessionStatus.failure;
    }
    _notify();
  }

  Future<void> signOut() async {
    final token = _token;
    try {
      if (token != null) api.setAuthToken(token);
      await api.logout();
    } on ApiFailure {
      // Local session must always be cleared even if revocation fails.
    }
    await _clearToken();
    _token = null;
    _user = null;
    _otpSent = false;
    _requestedPhone = null;
    _errorMessage = null;
    _status = AuthSessionStatus.unauthenticated;
    _notify();
  }

  String? _extractToken(Map<String, dynamic> result) {
    for (final key in const ['token', 'access_token', 'bearer_token']) {
      final value = result[key];
      if (value is String && value.isNotEmpty) return value;
    }
    final data = result['data'];
    if (data is Map) {
      for (final key in const ['token', 'access_token', 'bearer_token']) {
        final value = data[key];
        if (value is String && value.isNotEmpty) return value;
      }
    }
    final auth = result['authentication'];
    if (auth is Map) {
      final value = auth['token'];
      if (value is String && value.isNotEmpty) return value;
    }
    return null;
  }

  Map<String, dynamic>? _extractUser(Map<String, dynamic> result) {
    final data = result['data'];
    if (data is Map<String, dynamic>) return data;
    return result;
  }

  Future<void> _clearToken() async {
    _token = null;
    await tokenStore.clear();
  }
}
