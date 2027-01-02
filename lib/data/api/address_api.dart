import 'api_client.dart';

class AddressApi {
  AddressApi(this._client);

  final ApiClient _client;

  Future<Map<String, dynamic>> fetchAddresses() async =>
      await _client.get('customer/addresses') as Map<String, dynamic>;

  Future<Map<String, dynamic>> fetchAddress(String id) async =>
      await _client.get('customer/addresses/$id') as Map<String, dynamic>;

  Future<Map<String, dynamic>> createAddress(Map<String, dynamic> body) async =>
      await _client.post('customer/addresses', body: body) as Map<String, dynamic>;

  Future<Map<String, dynamic>> updateAddress(String id, Map<String, dynamic> body) async =>
      await _client.put('customer/addresses/$id', body: body) as Map<String, dynamic>;

  Future<void> deleteAddress(String id) async =>
      await _client.delete('customer/addresses/$id');

  Future<void> setDefaultAddress(String id) async =>
      await _client.post('customer/addresses/$id/default');
}
