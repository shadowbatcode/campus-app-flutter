import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_app/router/AppRoutes.dart';
import 'package:mental_app/api/AuthApi.dart';
import 'package:mental_app/components/common/CustomToast.dart';
/// RegisterPage contains the Register form.
class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key, required this.title}) : super(key: key);
  final String title; // 标题

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();
  String dropdownValue = '+86'; // 电话方式
  String _phone=""; // 手机号
  bool _isSelectedPw = false;
  bool _isSelectedAg = false;
  bool _isObscure = true; // 控制密码是否隐藏
  static final String _title="手机号码";
  bool _isSendingVerification = false; // 验证码是否开始获取
  
  String phoneCode="";
  bool _isVerifyCode=false;
  @override
  Widget build(BuildContext context) {
  CustomToast.init(context); // 初始化FToast
    return Scaffold(

      backgroundColor: Colors.lightBlue.shade100, // Page background color
      body: Container(
        decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color.fromRGBO(151, 199, 238,1), Color.fromRGBO(247, 247, 247,1)], // Replace with desired colors
        ),
      ),
        child:Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 60),
          children: [
            const SizedBox(height: kToolbarHeight),
            buildTitle(),
            const SizedBox(height: 30),
            // buildPhoneTextField(),
            // const SizedBox(height: 30),
            // buildPasswordTextField(context),
            buildEditTextArea(context),
            const SizedBox(height: 30),
            buildCheckBoxArea(context),
            const SizedBox(height: 120),
            buildRegisterButton(context),
            const SizedBox(height: 30),
            buildOtherRegisterText(),
            buildOtherMethod(context),
          ],
        ),
      ),
      )
    );
  }
  // 输入
  Widget buildEditTextArea(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: TextFormField(
              validator: (value) {
              if (value == null || value.isEmpty) {
                return '请输入手机号';
              }

              // 使用正则表达式检查手机号格式
              if (!RegExp(r'^[1-9][0-9]{10}$').hasMatch(value)) {
                return '请输入有效的手机号';
              }
              return null;
            },
            onChanged: (String? newValue){
              setState(() {
                // debugPrint("phone$newValue");
                _phone=newValue!;
              });
            },
            controller: _controller,
            decoration: InputDecoration(
              border: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.blue.shade300), // Replace with exact color
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.blue.shade300), // Replace with exact color
              ),
              prefixIcon: DropdownButton<String>(
                value: dropdownValue,
                icon: const Icon(Icons.arrow_drop_down, color: Colors.black),
                style: const TextStyle(color: Colors.black),
                underline: Container(
                  height: 0,
                  color: Colors.transparent,
                ),
                onChanged: (String? newValue) {
                  setState(() {
                    dropdownValue = newValue!;
                  });
                },
                items: <String>['+86', '+1', '+91', '+33']
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
              hintText: '请输入手机号码',
              hintStyle: TextStyle(color: Colors.grey.shade500), // Replace with the exact color from the image
            ),
          ),
        ),
        const SizedBox(height:30),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: buildPasswordTextField(context),
        )
      ],
    );
  }
  Widget buildUserRegisterText(){
    return Padding(
          padding: const EdgeInsets.all(8),
          child: Text(
          "User Register",
      ),
      
  );
  }
  // Build title widget
  Widget buildTitle() {
    return 
    Row(
      children: [
        IconButton(
          icon: Icon(
            Icons.phone_android,
            color: Colors.black,
            size:36,
          ),
          onPressed: () {
          },
        ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
          _title,
          style: TextStyle(
            fontSize: 18.0, // Adjust text size as needed
          ),
          textAlign: TextAlign.center,

        ),
    )
        ]
    );
  }



Widget buildPasswordTextField(BuildContext context) {
  return TextFormField(
    obscureText: _isObscure,
    onChanged: (value) => {
      setState(() => {
        debugPrint("phoneCode$phoneCode"),
        phoneCode=value
      },)
    },
    decoration: InputDecoration(
    
      hintText: '请输入验证码',
      suffixIcon: _isSendingVerification
          ? CircularProgressIndicator() // 显示 loading 动画
          : TextButton(
              onPressed: () async {
                setState(() {
                  _isSendingVerification = true; // 开始发送请求前，设置为 true
                });
                try {
                  // 获取验证码
                  await AuthApi.SendPhoneVerification(_phone).then((res) => 
                    setState((){
                    debugPrint("result$res");
                    var code=res.data['code'];
                    var msg=res.data['msg'];
                      if(code==200){
                      CustomToast.showToast(
                        message: msg,
                        type:ToastMessageType.success,
                      );
                      _isVerifyCode=true;
                      }else{
                        CustomToast.showToast(
                        message: msg,
                        type:ToastMessageType.warning,
                      );
                      }
                    })
                  );
                } catch (e) {
                    CustomToast.showToast(
                        message: '网络错误',
                        type:ToastMessageType.error,
                      );
                  // 处理任何错误
                  print(e);
                }
                setState(() {
                  _isSendingVerification = false; // 请求结束后，设置为 false
                });
              },
              child: Text(
                '获取验证码',
                style: TextStyle(color: Colors.black, fontSize: 18),
              ),
            ),
    ),
    validator: (value) {
      if (value == null || value.isEmpty) return '请输入验证码';
      return null;
    },
  );
}


  // 忘记密码
  Widget buildForgetPasswordText(BuildContext context) {
    return Align(
        alignment: Alignment.centerRight,
        child: Row(
          children: [
                      TextButton(
          child: const Text(
            '登录遇到问题?',
            style: TextStyle(color: Color.fromRGBO(111, 219, 77,1)),
          ),
          onPressed: () {
            // Implement forget password functionality
          },
        ),
          ],
          
        )
      );
  }

 Widget buildRegisterButton(BuildContext context) {
  return Align(
    child: SizedBox(
      height: 55,
      width: 450,
      child: ElevatedButton(
        child: const Text('登录', style: TextStyle(fontSize: 18, color: Color.fromRGBO(87, 107, 116, 1))),
        onPressed: () async {
          if (_formKey.currentState?.validate() ?? false) {
            _formKey.currentState?.save();
            AuthApi.VerifyCode(_phone, phoneCode).then((res) {
              debugPrint('result$res');
              if (res.data['code'] == 200) {
                CustomToast.showToast(
                  type: ToastMessageType.success,
                  message: res.data['msg'],
                );
                // 进入主界面
                if(_isSelectedAg)
                Get.offAndToNamed(AppRoutes.HomePages);
                else
                CustomToast.showToast(type:ToastMessageType.warning,
                message:"请同意协议"
                );
              } else {
                CustomToast.showToast(
                  type: ToastMessageType.warning,
                  message: res.data['msg'],
                );
              }
            }).catchError((e) {
              // 错误处理
              CustomToast.showToast(type: ToastMessageType.error, message: '网络错误');
            });
          }
        },
        style: ButtonStyle(
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          backgroundColor: MaterialStateProperty.all(Color.fromRGBO(107, 207, 253, 1)),
        ),
      ),
    ),
  );
}

  // 多选框
    Widget buildCheckBoxArea(BuildContext context) {
      return Column(
        children: [
        Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // The checkbox and its label on the left
                    TextButton(
                      onPressed: () {
                        // Navigate to the login page
                        Get.offAllNamed(AppRoutes.LoginPages);
                      },
                      child: Text(
                        '密码登录',
                        style: TextStyle(
                          
                          color: Colors.black, // Use your app's theme color.
                        ),
                      ),
                    ),
                    buildForgetPasswordText(context)

              ],
            ),
            Row(
                children: [
                  Checkbox(
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    value: _isSelectedAg,
                    onChanged: (bool? newValue) {
                      setState(() {
                        _isSelectedAg = newValue!;
                      });
                    },
                    side: MaterialStateBorderSide.resolveWith((Set<MaterialState> states) {
                    if (states.contains(MaterialState.selected)) {
                        //修改勾选时边框颜色为红色
                        return const BorderSide(width: 2, color: Colors.lightBlue);
                    }
                        //修改默认时边框颜色为绿色
                        return const BorderSide(width: 2, color: Color.fromRGBO(107, 207, 253,1));
                    }),
                    // 设置圆角
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4), // Match the borderRadius in the image
                    ),
                    activeColor: Colors.lightBlue, // Background color when the checkbox is selected
                    checkColor: Colors.white, // Color of the check icon
                    fillColor: MaterialStateProperty.resolveWith<Color>((Set<MaterialState> states) {
                      if (states.contains(MaterialState.selected)) {
                        return Colors.lightBlue; // Background color when the checkbox is selected
                      }
                      return Color.fromRGBO(255, 255, 255,1); // Transparent background when the checkbox is not selected
                    }),
                    
                  ),
                  Expanded(
                    child: Text('我已阅读并同意XXX用户协议和隐私政策'),
                  ),
                ],
            ),
        ],
      );
    }
    Widget buildOtherRegisterText() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Flexible(
            child: Divider(
              color: Colors.grey,
              thickness: 1,
              indent: 100,
              endIndent: 10, // 尾部间距
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0), // Adjust the padding as needed
            child: Text(
              '其他账号登录',
              style: TextStyle(color: Color.fromRGBO(107, 207, 253, 1), fontWeight: FontWeight.bold),
            ),
          ),
          Flexible(
            child: Divider(
              color: Colors.grey,
              thickness: 1,
              indent: 10, // 头部间距
              endIndent: 100,
            ),
          ),
        ],
      );
    }

  // 微信图标
  Widget buildOtherMethod(BuildContext context) {
    List<Map<String, dynamic>> _RegisterMethod = [
      {
        "title": "wechat",
        "icon": Icons.wechat,
      },
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _RegisterMethod.map((item) {
        return IconButton(
          icon: new Icon(item['icon'], color: Color.fromRGBO(96, 209, 81,1),size: 36.0,),
          onPressed: () {
            // Implement other Register method functionality
          },
        );
      }).toList(),
    );
  }

  // Build register text widget
  Widget buildRegisterText(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('没有账号？', style: TextStyle(color: Colors.white)),
          GestureDetector(
            child: const Text(
              '点击注册',
              style: TextStyle(decoration: TextDecoration.underline, color: Colors.white),
            ),
            onTap: () {
              // Implement registration functionality
            },
          ),
        ],
      ),
    );
  }
}
