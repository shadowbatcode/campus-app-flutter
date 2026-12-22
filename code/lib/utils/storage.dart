import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  // 私有构造函数，防止外部实例化
  LocalStorage._privateConstructor();

  // 提供一个公共的访问点
  static final LocalStorage instance = LocalStorage._privateConstructor();

  // 保存Token
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  // 获取Token
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  // 其他可能的功能，比如删除Token
  Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }
}
