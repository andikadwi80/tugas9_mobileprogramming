
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_controller.dart';

class CounterGetBuilderPage extends StatelessWidget {
  CounterGetBuilderPage({super.key});

  final CounterController controller =
      Get.find<CounterController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter GetX - GetBuilder'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.swap_horiz),
            tooltip: 'Ke Obx',
            onPressed: () {
              Get.back();
            },
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'COUNTER MENGGUNAKAN GETBUILDER',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Manual State Management',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            GetBuilder<CounterController>(
              builder: (controller) {
                return Text(
                  '${controller.countBuilder}',
                  style: const TextStyle(
                    fontSize: 70,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: controller.decrementBuilder,
                  child: const Icon(Icons.remove),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: controller.incrementBuilder,
                  child: const Icon(Icons.add),
                ),
              ],
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: controller.confirmResetBuilder,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset Counter'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),

            const SizedBox(height: 30),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'UI diperbarui secara manual menggunakan update()',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Perbedaan: Obx memperbarui UI otomatis saat '
                'nilai .obs berubah, sedangkan GetBuilder '
                'memerlukan pemanggilan update() secara manual.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
