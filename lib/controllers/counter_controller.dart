
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class CounterController extends GetxController {
  // Counter menggunakan Obx
  var countObx = 0.obs;

  // Counter menggunakan GetBuilder
  int countBuilder = 0;

  void incrementObx() {
    countObx++;

    if (countObx.value > 0 && countObx.value % 10 == 0) {
      showCongratulations(countObx.value);
    }
  }

  void decrementObx() {
    countObx--;
  }

  void incrementBuilder() {
    countBuilder++;
    update();

    if (countBuilder > 0 && countBuilder % 10 == 0) {
      showCongratulations(countBuilder);
    }
  }

  void decrementBuilder() {
    countBuilder--;
    update();
  }

  void showCongratulations(int value) {
    Get.snackbar(
      'Selamat!',
      'Counter berhasil mencapai $value!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  void confirmResetObx() {
    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset counter ke 0?',
      textCancel: 'Batal',
      textConfirm: 'Ya, Reset',
      confirmTextColor: Colors.white,
      onConfirm: () {
        countObx.value = 0;
        Get.back();
      },
    );
  }

  void confirmResetBuilder() {
    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset counter ke 0?',
      textCancel: 'Batal',
      textConfirm: 'Ya, Reset',
      confirmTextColor: Colors.white,
      onConfirm: () {
        countBuilder = 0;
        update();
        Get.back();
      },
    );
  }
}
