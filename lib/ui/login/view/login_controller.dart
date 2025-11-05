import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/app_class.dart';
import '../../../app/app_routes.dart';

class LoginController extends GetxController{
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool checkValidations() {
    if (emailController.text.trim().isEmpty) {
      Get.snackbar('Email', 'Please enter email');
      return false;
    } else if (passwordController.text.trim().isEmpty) {
      Get.snackbar('Password', 'Please enter password');
      return false;
    }
    return true;
  }

  login() async {
    if (checkValidations()) {
      AppClass().showLoading(true);
      try {
        final userCred = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
        print('User : ${userCred}');
        Get.offAllNamed(AppRoutes.initialRoute);
        Get.snackbar('Login', 'Login success');
        AppClass().showLoading(false);
      } on FirebaseException catch (e) {
        Get.snackbar('Error', '${e.message}');
        AppClass().showLoading(false);
      } finally {
        AppClass().showLoading(false);
      }
    }
  }
}