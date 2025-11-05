import 'package:get/get.dart';
import 'package:pratical_task/ui/home/binding/home_binding.dart';
import 'package:pratical_task/ui/home/view/home_view.dart';
import 'package:pratical_task/ui/login/binding/login_binding.dart';
import 'package:pratical_task/ui/login/view/login_view.dart';
import 'package:pratical_task/ui/register/binding/register_binding.dart';
import 'package:pratical_task/ui/register/view/register_view.dart';
import 'package:pratical_task/ui/task_details/binding/task_detail_binding.dart';

import '../ui/task_details/view/tsk_detail_view.dart';

class AppRoutes {
  static const initialRoute = '/';
  static const registerRoute = '/register';
  static const loginRoute = '/login';
  static const taskDetailRoute = '/taskDetailRoute';

  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.initialRoute,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.loginRoute,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.registerRoute,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.taskDetailRoute,
      page: () => const TaskDetailView(),
      binding: TaskDetailBinding(),
    ),
  ];
}