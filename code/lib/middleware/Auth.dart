import 'package:get/get.dart';
import 'package:mental_app/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:mental_app/router/AppRoutes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    return LocalStorage.instance.hasToken
        ? null
        : const RouteSettings(name: AppRoutes.LoginPages);
  }
}
