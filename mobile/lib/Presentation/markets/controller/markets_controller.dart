import 'package:get/get.dart';
import '../../../data/apiClient/api_client.dart';
import '../models/stock_search_model.dart';
import 'markets_repository.dart';

class MarketsController extends GetxController {
  final _repository = MarketsRepository();
  final results = <StockSearchResult>[].obs;
  final error = ''.obs;
  final query = ''.obs;

  @override
  void onInit() {
    super.onInit();
    debounce(query, _search, time: const Duration(milliseconds: 400));
  }

  Future<void> _search(String text) async {
    error.value = '';
    if (text.isEmpty) return results.clear();
    try {
      final found = await _repository.search(text);
      if (text == query.value) results.assignAll(found);
    } catch (e) {
      if (text != query.value) return;
      results.clear();
      error.value = ApiClient.errorMessage(e);
    }
  }
}
