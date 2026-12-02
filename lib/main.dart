
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/counter_controller.dart';
import 'pages/counter_obx_page.dart';

void main() {
  Get.put(CounterController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Counter GetX T9',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: CounterObxPage(),
    );
  }
}
