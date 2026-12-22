// 工具类
class Utils {
  static String imgGet(String name) {
    return 'assets/images/$name';
  }
    // 判断是否为电子邮件格式
  static bool isEmail(String value) {
    final emailRegExp = RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$');
    return emailRegExp.hasMatch(value);
  }

  // 判断是否为电话号码格式
  static bool isPhoneNumber(String value) {
    final phoneRegExp = RegExp(r'^1[3-9]\d{9}$'); // 大陆手机号
    return phoneRegExp.hasMatch(value);
  }

  // 判断是否为学生ID格式
  static bool isStudentId(String value) {
    final studentIdRegExp = RegExp(r'^\d{11}$'); // 11位数字
    return studentIdRegExp.hasMatch(value);
  }
}