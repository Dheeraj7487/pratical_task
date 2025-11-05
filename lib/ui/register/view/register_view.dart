import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:pratical_task/ui/login/view/login_controller.dart';
import 'package:pratical_task/ui/register/view/register_controller.dart';
import 'package:pratical_task/utility/utils.dart';

import '../../../app/app_colors.dart';
import '../../../app/app_routes.dart';
import '../../../widgets/common_app_button.dart';
import '../../../widgets/common_app_input.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Utils.closeKeyboard();
      },
      child: Scaffold(
        backgroundColor: AppColors.colorWhite,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CommonAppInput(
                textEditingController: controller.nameController,
                borderRadius: 10,
                labelText: 'Name',
              ),
              SizedBox(height: 10.h,),
              CommonAppInput(
                textEditingController: controller.emailController,
                borderRadius: 10,
                labelText: 'Email',
              ),
              SizedBox(height: 10.h,),
              CommonAppInput(
                textEditingController: controller.passwordController,
                borderRadius: 10,
                labelText: 'Password',
              ),
              SizedBox(height: 10.h,),
              CommonAppInput(
                textEditingController: controller.confirmPasswordController,
                borderRadius: 10,
                labelText: 'Confirm Password',
              ),
              SizedBox(height: 20.h,),
              CommonAppButton(text: 'Register',
                  onClick: (){
                controller.register();
                  }),

              SizedBox(height: 50.h,),
              RichText(
                  text: TextSpan(
                      style: TextStyle(color: Colors.black),
                      children: [
                        TextSpan(text: 'Already have an account  '),
                        TextSpan(text: 'Login',
                            style: TextStyle(color: AppColors.colorBlack,fontSize: 16,decoration: TextDecoration.underline),
                            recognizer: TapGestureRecognizer()..onTap =() {
                              Get.offNamed(AppRoutes.loginRoute);
                            }),
                      ]
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
