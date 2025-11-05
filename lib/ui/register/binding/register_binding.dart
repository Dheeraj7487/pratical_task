import 'package:get/get.dart';
import 'package:pratical_task/ui/login/view/login_controller.dart';
import 'package:pratical_task/ui/register/view/register_controller.dart';

class RegisterBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => RegisterController());
  }

}