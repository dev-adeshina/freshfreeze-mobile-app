import '../api/package_api.dart';
import '../models/promotional_package.dart';

class PackageRepository {
  PackageRepository(this._api);

  final PackageApi _api;

  Future<List<PromotionalPackage>> packages() async {
    final raw = await _api.fetchPackages();
    return raw
        .whereType<Map<String, dynamic>>()
        .map(PromotionalPackage.fromJson)
        .toList();
  }
}
