import 'package:mental_app/page/login/LoginPages.dart';
import 'package:mental_app/page/login/RegisterPages.dart';
import 'package:mental_app/page/login/forgetPwd.dart';
import 'package:mental_app/page/home/leading_page.dart';
import 'package:mental_app/page/home/home_page.dart';
import 'package:mental_app/page/home/function_page.dart';
import 'package:mental_app/page/home/commu_page.dart';
import 'package:mental_app/page/home/release_page.dart';
import 'package:mental_app/page/home/admin_page.dart';
// import 'package:mental_app/page/home/home_page.dart'
import 'AppRoutes.dart';
import 'package:get/get.dart';
import 'package:mental_app/middleware/Auth.dart';
class AppPages {
  static const INITIAL = AppRoutes.LeadingPages;
  static GetPage<dynamic> addMiddleware(GetPage<dynamic> page) {
    const publicRoutes = {
      AppRoutes.LeadingPages, AppRoutes.LoginPages,
      AppRoutes.RegisterPages, AppRoutes.ForgetPwdPages,
    };
    if (publicRoutes.contains(page.name)) return page;

    return GetPage(
      name: page.name,
      page: page.page,
      middlewares: [AuthMiddleware()], // 添加AuthMiddleware拦截器
    );
  }

  static final routes = [
    // 引导页
    addMiddleware(GetPage(
      name: AppRoutes.LeadingPages,
      page: () => LeadingPage(),
    )),
    // 登录
    addMiddleware(GetPage(
      name: AppRoutes.LoginPages,
      page: () => const LoginPage(title: "用户登录"),
    )),
    // 注册
    addMiddleware(GetPage(
      name: AppRoutes.RegisterPages,
      page: () => const RegisterPage(title: "用户注册"),
    )),
    // 忘记密码
    addMiddleware(GetPage(
      name: AppRoutes.ForgetPwdPages,
      page: () => ForgetPwdPage(),
    )),
    // 首页
    addMiddleware(GetPage(
      name: AppRoutes.HomePages,
      page: () => HomePage(),
    )),
    // 功能页
    addMiddleware(GetPage(
      name: AppRoutes.FunctionPages,
      page: () => function_Widget(),
    )),
    // 发布页
    addMiddleware(GetPage(
      name: AppRoutes.ReleasePages,
      page: () => const ReleasePage(),
    )),
    // 交流页
    addMiddleware(GetPage(
      name: AppRoutes.CommunicationPages,
      page: () => commu_Widget(),
    )),
    // 用户页
    addMiddleware(GetPage(
      name: AppRoutes.AdminPages,
      page: () => admin_Widget(),
    ))
  ];
}
