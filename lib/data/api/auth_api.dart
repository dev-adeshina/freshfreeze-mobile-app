import 'api_client.dart';

/// Laravel authentication contract under `/api/v1/auth/customer`.
class AuthApi {
  AuthApi(this._client);

  final ApiClient _client;

  void setAuthToken(String? token) => _client.setAuthToken(token);

  /// Requests an OTP to [phone] (max 32 characters).
  Future<Map<String, dynamic>> requestOtp(String phone) async =>
      await _client.post('auth/customer/otp/request', body: {'phone': phone}) as Map<String, dynamic>;

  /// Verifies a six-digit [code] with optional [deviceName] (max 100).
  Future<Map<String, dynamic>> verifyOtp(String phone, String code, {String? deviceName}) async =>
      await _client.post(
        'auth/customer/otp/verify',
        body: {
          'phone': phone,
          'code': code,
          ... (deviceName != null ? {'device_name': deviceName} : <String, dynamic>{}),
        },
      ) as Map<String, dynamic>;

  /// Returns the authenticated customer profile.
  Future<Map<String, dynamic>> me() async =>
      await _client.get('auth/customer/me') as Map<String, dynamic>;

  /// Revokes the current Sanctum token.
  Future<void> logout() async =>
      await _client.post('auth/customer/logout');
}
