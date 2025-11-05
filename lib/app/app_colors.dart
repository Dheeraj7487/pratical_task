import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pratical_task/ui/home/view/home_controller.dart';
import 'package:pratical_task/ui/login/view/login_controller.dart';

class AppColors extends GetxController {
  static AppColors get to => Get.find();


  @override
  void onInit() {
    Get.put(LoginController());
    super.onInit();
  }


  static const Color appColor = Color(0xFF92C7C7);
  static const Color textColor = Color(0xFF020306);

  static const Color colorWhite = Color(0xFFFFFFFF);
  static const Color colorBlack = Color(0xFF000000);
  static const Color color4D4E50 = Color(0xFF4D4E50);




}