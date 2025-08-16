import 'package:dokon_savdo_online/controllers/auth_controller.dart';
import 'package:dokon_savdo_online/controllers/theme_controller.dart';
import 'package:dokon_savdo_online/utils/app_themes.dart';
import 'package:dokon_savdo_online/view/widgets/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  Get.put(ThemeController());
  Get.put(AuthController());
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  final themeController = Get.find<ThemeController>();
   MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Moda dokoni',
      theme: AppThemes.light,
      darkTheme: AppThemes.dark,
      themeMode: themeController.theme,
      defaultTransition: Transition.fade,


      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
      home:  SplashScreen(),
    );
  }
}

