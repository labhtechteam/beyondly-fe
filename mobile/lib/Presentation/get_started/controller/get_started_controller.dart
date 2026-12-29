import 'package:get/get.dart';
import '../../../data/apiClient/api_client.dart';
import '../../../utils/token_manager.dart';
import 'get_started_repository.dart';

class GetStartedController extends GetxController {
  final _repository = GetStartedRepository();
  final otpSent = false.obs;
  final loading = false.obs;
  final error = ''.obs;
  String _phone = '';

  Future<void> submit(String input) async {
    if (loading.value) return;
    loading.value = true;
    error.value = '';
    try {
      if (!otpSent.value) {
        await _repository.generateOtp(input);
        _phone = input;
        otpSent.value = true;
      } else {
        await TokenManager.save(await _repository.verifyOtp(_phone, input));
      }
    } catch (e) {
      error.value = ApiClient.errorMessage(e);
    } finally {
      loading.value = false;
    }
  }
}
