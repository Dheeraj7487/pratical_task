import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pratical_task/app/app_class.dart';
import 'package:pratical_task/app/app_routes.dart';

class RegisterController extends GetxController{
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool checkValidations() {
    if (nameController.text.trim().isEmpty) {
      Get.snackbar('Name', 'Please enter name');
      return false;
    } else if (emailController.text.trim().isEmpty) {
      Get.snackbar('Email', 'Please enter email');
      return false;
    } else if (passwordController.text.trim().isEmpty) {
      Get.snackbar('Password', 'Please enter password');
      return false;
    } else if (confirmPasswordController.text.trim().isEmpty) {
      Get.snackbar('Confirm password', 'Please enter confirm password');
      return false;
    }
    return true;
  }

  register() async{
    if(checkValidations()) {
      AppClass().showLoading(true);
      try {
        final userCred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
        Get.offAllNamed(AppRoutes.initialRoute);
        Get.snackbar('Register', 'Register success');
        AppClass().showLoading(false);
      } on FirebaseException catch (e) {
        Get.snackbar('Error', '${e.message}');
        AppClass().showLoading(false);
      } finally {
        AppClass().showLoading(false);
      }
    }
  }

  @override
  void onInit() {
    super.onInit();
  }


}