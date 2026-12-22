import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_app/page/login/LoginPages.dart';
import 'package:mental_app/router/AppPages.dart';
import 'package:mental_app/api/AuthApi.dart';
import 'package:mental_app/middleware/Auth.dart';
/// MyApp is the root of the application.
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  static const String _title = "心理管理系统";
  @override
  Widget build(BuildContext context) {
    AuthApi.initializeInterceptors();
  return GetMaterialApp(
      title: _title,
      color: Colors.black,
      theme: ThemeData(
      textTheme: TextTheme(
        headline6: TextStyle(fontFamily: 'CustomFont', fontSize: 20),
      ),
      primarySwatch: Colors.amber,
    ),
      darkTheme: ThemeData(primarySwatch: Colors.brown),
      defaultTransition: Transition.native,
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      // home: const LoginPage()
    );
  }
}