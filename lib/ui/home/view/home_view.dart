import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pratical_task/app/app_routes.dart';
import 'package:pratical_task/widgets/common_app_bar.dart';
import 'package:pratical_task/widgets/common_text.dart';
import '../../../app/app_colors.dart';
import '../../../utility/utils.dart';
import 'home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Utils.closeKeyboard();
      },
      child: Scaffold(
        backgroundColor: AppColors.colorWhite,
        appBar: CommonAppbar(text: 'Home',isLeading: false,),
        body: Obx(() {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: controller.isLocationAhm.value == true ? Center(child: CommonText(text: 'No data found that location')) : ListView.builder(
                itemCount: controller.taskData.length,
                  itemBuilder: (context,index){
                  final taskData = controller.taskData[index];
                    return GestureDetector(
                      onTap: (){
                        Get.toNamed(AppRoutes.taskDetailRoute,arguments: {
                          'name' : taskData['taskName'].toString(),
                          'description' : taskData['taskDescription'].toString(),
                          'time' : taskData['taskTime'],
                          'prority' : taskData['prority'],
                        });
                        },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(text: 'Name : ${taskData['taskName']}'),
                          SizedBox(height: 5.h,),
                          CommonText(text: 'Description : ${taskData['taskDescription']}'),
                          SizedBox(height: 5.h,),
                          CommonText(text: 'Time : ${DateFormat('HH:mm:ss').format(taskData['taskTime'])}'),
                          SizedBox(height: 5.h,),
                          CommonText(text: 'Prority : ${taskData['prority']}'),
                          SizedBox(height: 5.h,),
                          Divider()
                        ],
                      ),
                    );
                  })
            );
          }
        ),
      ),
    );
  }
}
