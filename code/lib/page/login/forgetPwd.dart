import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_app/router/AppRoutes.dart';
class ForgetPwdPage extends StatefulWidget {
  @override
  _ForgetPwdPageState createState() => _ForgetPwdPageState();
}

class _ForgetPwdPageState extends State<ForgetPwdPage> {
  final _formKey = GlobalKey<FormState>();
  String? _phone;
  String? _code;
  String? _password;
  String? _confirmPassword;
  bool _obscureText = true; // 控制密码是否可见
  bool _obscureText_again = true; // 控制再次输入密码是否可见

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '找回密码',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Color.fromRGBO(88, 185, 255, 1),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Get.offAllNamed(AppRoutes.LoginPages);
          },
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.0),
        child: Form(
          key: _formKey,
          child: ListView(
            padding: EdgeInsets.all(16.0),
            children: [
              TextFormField(
                decoration: InputDecoration(
                  icon: Icon(Icons.phone_android_outlined),
                  hintText: '请输入用户名',
                  border: UnderlineInputBorder(),
                ),
                onSaved: (value) => _phone = value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入用户名';
                  }
                  return null;
                },
              ),
              SizedBox(height:20),

              TextFormField(
              decoration: InputDecoration(
                icon: Icon(Icons.email_outlined),
                hintText: '请输入验证码',
                border: UnderlineInputBorder(),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min, // 重要：这里保证 Row 的宽度仅包括内部元素的宽度
                  children: <Widget>[
                    Container(
                      height: 20,
                      child: VerticalDivider(
                        color: Colors.grey, // 分割线颜色
                        width: 20, // 分割线厚度
                        thickness: 1, // 分割线宽度
                      ),
                    ),
                    ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  _formKey.currentState!.save();
                                  // 这里可以处理数据，例如调用 API 来修改密码
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                primary: Color.fromRGBO(45, 155, 206, 1), // 背景颜色
                                onPrimary: Colors.white, // 文字颜色
                                
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10), // 圆角半径
                                ),
                              ),
                              child: Text(
                                '获取验证码',
                                style: TextStyle(
                                  fontSize: 12, // 文字大小
                                  fontWeight: FontWeight.bold, // 字体粗细
                                ),
                              ),
                            ),
                  ],
                ),
              ),
              onSaved: (value) => _code = value,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '请输入验证码';
                }
                return null;
              },
            ),

              SizedBox(height:20),

              TextFormField(
                decoration: InputDecoration(
                  icon: Icon(Icons.lock_outline),
                  hintText: '请输入密码',
                  border: UnderlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                  ),
                ),
                obscureText: _obscureText,
                onSaved: (value) => _password = value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入密码';
                  }
                  return null;
                },
              ),
              SizedBox(height:20),
              TextFormField(
                decoration: InputDecoration(
                  icon: Icon(Icons.lock_outline),
                  hintText: '请再次确认密码',
                  border: UnderlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureText_again ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureText_again = !_obscureText_again;
                      });
                    },
                  ),
                ),
                obscureText: _obscureText_again,
                onSaved: (value) => _confirmPassword = value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请再次确认密码';
                  }
                  if (_password != value) {
                    return '两次输入的密码不一致';
                  }
                  return null;
                },
              ),
              SizedBox(height:20),

              Padding(
                padding: EdgeInsets.symmetric(vertical: 36.0,horizontal:12),
                child:
              Text("需6-12位由数字、字母、符号组成，至少两种",
              textAlign:TextAlign.center,
              style:TextStyle(
                      fontSize: 16, // 文字大小
                    
                    ),
              ),
                
              ),
              SizedBox(height:20),

              Padding(
                padding: EdgeInsets.symmetric(vertical: 24.0,horizontal:12),
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      // 这里可以处理数据，例如调用 API 来修改密码
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    primary: Color.fromRGBO(45, 155, 206, 1), // 背景颜色
                    onPrimary: Colors.white, // 文字颜色
                    
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // 圆角半径
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15), // 按钮内边距
                  ),
                  child: Text(
                    '确认修改密码',
                    style: TextStyle(
                      fontSize: 24, // 文字大小
                      fontWeight: FontWeight.bold, // 字体粗细
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
