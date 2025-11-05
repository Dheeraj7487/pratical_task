import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'app/app_colors.dart';
import 'app/app_routes.dart';
import 'app/app_theme.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  Get.put(AppColors());
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then(
        (value) {
          runApp(MyApp(),);
    },
  );
}


class MyApp extends StatelessWidget {

  const MyApp({super.key,});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: AppTheme.designSizePhone,
      builder: (_, widget) => GetMaterialApp(
        enableLog: true,
        title: 'Pratical Task',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppColors.color4D4E50,
        ),
        darkTheme: ThemeData.light(),
        themeMode: ThemeMode.light,
        getPages: AppRoutes.pages,
        initialRoute: AppRoutes.loginRoute,
        locale: const Locale("en"),
        fallbackLocale:  const Locale("en"),
        // home: Home1(),
      ),
    );
  }

}

