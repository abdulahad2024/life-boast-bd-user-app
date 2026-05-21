import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/config/app_config.dart';
import 'package:life_boost_bd/app/core/theme/app_theme.dart';

import 'app/routes/app_pages.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppConfig.appName,
      initialRoute: AppPages.INITIAL,
      themeMode: ThemeMode.light,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      getPages: AppPages.routes,
      defaultTransition: Transition.cupertino,
    ),
  );
}
