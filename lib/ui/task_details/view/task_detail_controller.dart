import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class TaskDetailController extends GetxController {

  var data = Get.arguments;
  RxString name = ''.obs;
  RxString prority = ''.obs;
  RxString description = ''.obs;
  Rx<DateTime> time = DateTime.now().obs;
  Timer? timer;
  bool isRunning = false;
  RxString currentTime = "".obs;
  RxInt remainingSeconds = 0.obs;

  @override
  void onInit() {
    super.onInit();
    name.value = data['name'];
    description.value = data['description'];
    time.value = data['time'];
    prority.value = data['prority'];
    remainingSeconds.value = time.value.minute * 60;

  }

  void startTimer() {
    if (isRunning) return;
      isRunning = true;
    resetTimer();
    remainingSeconds.value = time.value.minute * 60;
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
        if (remainingSeconds > 0) {
          remainingSeconds--;
        } else {
          t.cancel();
          isRunning = false;

          Get.snackbar(
            'Time Up',
            'Task completed!',
          );
        }
      });
  }

  void resetTimer() {
    timer?.cancel();
      remainingSeconds.value = time.value.minute * 60;
      isRunning = false;
  }

  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs";
  }


  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

}
