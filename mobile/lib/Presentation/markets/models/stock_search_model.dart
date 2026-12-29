class StockSearchResult {
  const StockSearchResult({required this.symbol, required this.name, required this.exchange});

  final String symbol;
  final String name;
  final String exchange;

  factory StockSearchResult.fromJson(Map<String, dynamic> j) => StockSearchResult(
        symbol: '${j['symbol'] ?? j['Symbol'] ?? j['ticker'] ?? ''}',
        name: '${j['companyName'] ?? j['name'] ?? j['description'] ?? ''}',
        exchange: '${j['exchange'] ?? ''}',
      );
}
