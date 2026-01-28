class Asset {
  final String id;
  final String name;
  final String symbol;
  final double price;
  final double change;

  Asset({
    required this.id,
    required this.name,
    required this.symbol,
    required this.price,
    required this.change,
  });

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      id: json['id'],
      name: json['name'],
      symbol: json['symbol'],
      price: json['price'].toDouble(),
      change: json['change'].toDouble(),
    );
  }
}
