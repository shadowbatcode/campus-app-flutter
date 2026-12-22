import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mental_app/config/config.dart';
import 'package:mental_app/utils/utils.dart';
import 'package:mental_app/utils/storage.dart';
import 'package:mental_app/router/AppRoutes.dart';
import 'package:get/get.dart' hide Response,FormData;
class AuthApi {
  static Dio dio = Dio();

  static void initializeInterceptors() {
    dio.interceptors.add(InterceptorsWrapper (
      // Request Interceptor
      onRequest: (options, handler) async{
        // Implement your logic here
        String? token=await LocalStorage.instance.getToken();
        // 如果token存在，添加到请求头
        if (token != null && token.isNotEmpty) {
          options.headers["Authorization"] = "Bearer $token";
        }else{
          // 删除Token
          await LocalStorage.instance.removeToken();
          // 返回登录界面
          Get.offAllNamed(AppRoutes.LoginPages);
        }
        debugPrint('Request to: ${options.uri} token:$token');
        // 返回请求头
        return handler.next(options); //continue
      },
      // Response Interceptor
      onResponse: (response, handler) {
        // Implement your logic here
        debugPrint('Response from: ${response.requestOptions.uri}');
        // You can modify the response here
        return handler.next(response); // continue
      },
      // Error Interceptor
      onError: (DioError e, handler) {
        debugPrint('Error: ${e.message}');
        return handler.next(e);
      },
    ));
  }
  // 发送验证码接口
  static Future<Response> SendPhoneVerification(String phone) async {
    Response response;  
    var formData = FormData.fromMap({
      'phoneNumber': phone,
    });
    debugPrint("Post->http://${Configs.host}:${Configs.port}/sms/send formData$phone");
    response = await dio.post(
        'http://${Configs.host}:${Configs.port}/sms/send',
        data: formData);

    return response;
  }
  // 验证验证码接口
    static Future<Response> VerifyCode(String phone,String smsCode) async {
    Response response;  
    var formData = FormData.fromMap({
      'phoneNumber': phone,
      'smsCode':smsCode
    });
    debugPrint("Post->http://${Configs.host}:${Configs.port}/sms/verify formData$formData");
    response = await dio.post(
        'http://${Configs.host}:${Configs.port}/sms/verify',
        data: formData);

    return response;
  }
  // 学号登录接口
  static Future<Response> Login(String username, String password) async {
    Response response;
    var formData;

    // 判断 username 的格式
    if (Utils.isEmail(username)) {
      formData = {
        'email': username,
        'password': password,
      };
    } else if (Utils.isPhoneNumber(username)) {
      formData ={
        'phone': username,
        'password': password,
      };
    } else if (Utils.isStudentId(username)) {
      formData = {
        'studentId': username,
        'password': password,
      };
    } else {
      // 未知格式啧返回空
      formData = {
        'studentId': username,
        'password': password,
      };
    }

    debugPrint("Post->http://${Configs.host}:${Configs.port}/student/login formData $formData");
    response = await dio.post(
      'http://${Configs.host}:${Configs.port}/student/login',
      data: formData,
    );
    return response;
  }
}