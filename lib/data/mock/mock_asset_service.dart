import '../../domain/models/asset.dart';
import '../../domain/services/asset_service.dart';

class MockAssetService implements AssetService {
  @override
  Future<List<Asset>> getAssets() async {
    // Simulando delay de rede
    await Future.delayed(const Duration(seconds: 1));

    return [
      Asset(
        id: '1',
        name: 'Apple Inc.',
        symbol: 'AAPL',
        price: 175.0,
        change: 1.5,
      ),
      Asset(
        id: '2',
        name: 'Microsoft',
        symbol: 'MSFT',
        price: 320.0,
        change: -0.5,
      ),
      Asset(
        id: '3',
        name: 'Google',
        symbol: 'GOOGL',
        price: 140.0,
        change: 0.8,
      ),
      Asset(
        id: '4',
        name: 'Amazon',
        symbol: 'AMZN',
        price: 130.0,
        change: -1.2,
      ),
      Asset(id: '5', name: 'Tesla', symbol: 'TSLA', price: 240.0, change: 3.0),
    ];
  }
}
