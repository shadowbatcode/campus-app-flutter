import 'package:get/get.dart';
import 'package:mental_app/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:mental_app/router/AppRoutes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route)  {
    LocalStorage.instance.getToken().then((token){
    // 检查token是否为null或空字符串
    if (token == null || token.isEmpty) {
      // 如果用户未登录，重定向到登录页面
      return RouteSettings(name: AppRoutes.LoginPages);
    }
    // 如果已登录，不进行重定向
    return null;
    });
  
  }

 @override
  GetPage<dynamic>? onPageCalled(GetPage<dynamic>? page) {
    // 页面被调用
    return page;
  }
}
