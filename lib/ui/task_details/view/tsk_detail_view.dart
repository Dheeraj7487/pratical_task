import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pratical_task/widgets/common_app_bar.dart';
import 'package:pratical_task/widgets/common_text.dart';
import '../../../app/app_colors.dart';
import '../../../utility/utils.dart';
import 'task_detail_controller.dart';

class TaskDetailView extends GetView<TaskDetailController> {
  const TaskDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Utils.closeKeyboard();
      },
      child: Scaffold(
        backgroundColor: AppColors.colorWhite,
        appBar: CommonAppbar(text: 'Task Detail'),
        body: Obx(() {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CommonText(text: 'Name : ${controller.name.value}'),
                  SizedBox(height: 5.h,),
                  CommonText(text: 'Description : ${controller.description.value}'),
                  SizedBox(height: 5.h,),
                  CommonText(text: 'Time : ${DateFormat('HH:mm:ss').format(controller.time.value)}'),
                  SizedBox(height: 5.h,),
                  CommonText(text: 'Prority : ${controller.prority.value}'),
                  SizedBox(height: 5.h,),
                  Divider(),

                  Center(
                    child: InkWell(
                      onTap: (){
                        controller.startTimer();
                      },
                      child: Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(20)
                        ),
                        child: Text('Check In'),
                      ),
                    )
                  ),

                  SizedBox(height: 20,),

                  Center(child: CommonText(text: '${controller.formatTime(controller.remainingSeconds.value)}',
                  textSize: 24,
                  ))

                  
                ],
              )
            );
          }
        ),
      ),
    );
  }
}
