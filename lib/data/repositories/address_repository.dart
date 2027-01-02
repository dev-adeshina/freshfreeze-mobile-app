import '../api/address_api.dart';

class AddressRepository {
  AddressRepository(this._api);

  final AddressApi _api;

  Future<Map<String, dynamic>> fetchAddresses() async => _api.fetchAddresses();
  Future<Map<String, dynamic>> fetchAddress(String id) async => _api.fetchAddress(id);
  Future<Map<String, dynamic>> createAddress(Map<String, dynamic> body) async =>
      _api.createAddress(body);
  Future<Map<String, dynamic>> updateAddress(String id, Map<String, dynamic> body) async =>
      _api.updateAddress(id, body);
  Future<void> deleteAddress(String id) => _api.deleteAddress(id);
  Future<void> setDefaultAddress(String id) => _api.setDefaultAddress(id);
}
