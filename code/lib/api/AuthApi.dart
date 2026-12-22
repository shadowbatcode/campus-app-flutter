import 'package:dio/dio.dart';

import '../config/config.dart';
import '../utils/utils.dart';

class AuthApi {
  static final Dio dio = Dio(BaseOptions(baseUrl: Configs.baseUrl));

  static Future<Response> SendPhoneVerification(String phone) {
    return dio.post('/sms/send', data: FormData.fromMap({
      'phoneNumber': phone,
    }));
  }

  static Future<Response> VerifyCode(String phone, String smsCode) {
    return dio.post('/sms/verify', data: FormData.fromMap({
      'phoneNumber': phone,
      'smsCode': smsCode,
    }));
  }

  static Future<Response> Login(String username, String password) {
    final field = Utils.isEmail(username)
        ? 'email'
        : Utils.isPhoneNumber(username)
            ? 'phone'
            : 'studentId';
    return dio.post('/student/login', data: {
      field: username,
      'password': password,
    });
  }
}
