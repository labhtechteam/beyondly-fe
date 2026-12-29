import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/get_started_controller.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  final controller = Get.put(GetStartedController());
  final input = TextEditingController();

  @override
  void dispose() {
    input.dispose();
    Get.delete<GetStartedController>();
    super.dispose();
  }

  Future<void> _submit() async {
    final wasSent = controller.otpSent.value;
    await controller.submit(input.text.trim());
    if (mounted && !wasSent && controller.otpSent.value) input.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Get started')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Obx(() => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: input,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: controller.otpSent.value ? 'Enter OTP' : 'Phone number',
                      errorText: controller.error.value.isEmpty ? null : controller.error.value,
                      errorMaxLines: 3,
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: controller.loading.value ? null : _submit,
                    child: Text(controller.otpSent.value ? 'Verify' : 'Send OTP'),
                  ),
                ],
              )),
        ),
      ),
    );
  }
}
