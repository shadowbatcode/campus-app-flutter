import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  // 私有构造函数，防止外部实例化
  LocalStorage._privateConstructor();

  // 提供一个公共的访问点
  static final LocalStorage instance = LocalStorage._privateConstructor();

  late final SharedPreferences prefs;

  Future<void> initialize() async {
    prefs = await SharedPreferences.getInstance();
  }

  bool get hasToken => prefs.getString('token')?.isNotEmpty ?? false;

  // 保存Token
  Future<void> saveToken(String token) async {
    await prefs.setString('token', token);
  }

  // 获取Token
  Future<String?> getToken() async {
    return prefs.getString('token');
  }

  // 其他可能的功能，比如删除Token
  Future<void> removeToken() async {
    await prefs.remove('token');
  }
}
