import '../../../data/apiClient/api_client.dart';
import '../../../data/apiClient/url_list.dart';

class GetStartedRepository {
  Future<void> generateOtp(String phone) =>
      ApiClient.dio.post(UrlList.otpGenerate, data: {'phone_number': phone});

  Future<String> verifyOtp(String phone, String otp) async {
    final res = await ApiClient.dio
        .post(UrlList.otpVerify, data: {'phone_number': phone, 'otp': otp});
    return res.data['access_token'] as String;
  }
}
