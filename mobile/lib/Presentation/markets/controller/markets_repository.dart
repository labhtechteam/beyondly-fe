import '../../../data/apiClient/api_client.dart';
import '../../../data/apiClient/url_list.dart';
import '../models/stock_search_model.dart';

class MarketsRepository {
  Future<List<StockSearchResult>> search(String criteria) async {
    final res = await ApiClient.dio
        .get(UrlList.marketSearch, queryParameters: {'criteria': criteria});
    return (res.data['results'] as List? ?? [])
        .map((e) => StockSearchResult.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
