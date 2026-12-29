import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/token_manager.dart';
import 'controller/markets_controller.dart';

class MarketsScreen extends StatefulWidget {
  const MarketsScreen({super.key});

  @override
  State<MarketsScreen> createState() => _MarketsScreenState();
}

class _MarketsScreenState extends State<MarketsScreen> {
  final controller = Get.put(MarketsController());

  @override
  void dispose() {
    Get.delete<MarketsController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Markets'),
        actions: const [IconButton(onPressed: TokenManager.clear, icon: Icon(Icons.logout))],
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            decoration: const InputDecoration(
                hintText: 'Search stocks', prefixIcon: Icon(Icons.search)),
            onChanged: (v) => controller.query.value = v.trim(),
          ),
        ),
        Expanded(
          child: Obx(() {
            if (controller.error.value.isNotEmpty) {
              return Center(child: Text(controller.error.value));
            }
            return ListView.builder(
              itemCount: controller.results.length,
              itemBuilder: (_, i) {
                final stock = controller.results[i];
                return ListTile(
                  title: Text(stock.symbol),
                  subtitle: Text(stock.name),
                  trailing: Text(stock.exchange),
                );
              },
            );
          }),
        ),
      ]),
    );
  }
}
