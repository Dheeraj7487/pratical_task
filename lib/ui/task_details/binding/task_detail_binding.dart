import 'package:get/get.dart';
import '../view/task_detail_controller.dart';

class TaskDetailBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => TaskDetailController());
  }

}