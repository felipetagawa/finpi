import '../models/asset.dart';

abstract class AssetService {
  Future<List<Asset>> getAssets();
}
