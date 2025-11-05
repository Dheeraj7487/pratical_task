import 'package:get/get.dart';
import 'package:pratical_task/ui/login/view/login_controller.dart';

class LoginBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController());
  }

}