import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_app/router/AppRoutes.dart';
import 'package:mental_app/components/common/CustomToast.dart';
import 'package:mental_app/api/AuthApi.dart';
import 'package:mental_app/utils/storage.dart';
/// LoginPage contains the login form.
class LoginPage extends StatefulWidget {
  const LoginPage({Key? key, required this.title}) : super(key: key);
  final String title;

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late String _username, _password;
  bool _isSelectedPw = false;
  bool _isSelectedAg = false;
  bool _isObscure = true; // 控制密码是否隐藏
  static final String _title="用户登录";
  @override
  Widget build(BuildContext context) {
  CustomToast.init(context); // 初始化FToast

    return Scaffold(

      backgroundColor: Colors.lightBlue.shade100, // Page background color
      body: 
      Container(
         decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color.fromRGBO(151, 199, 238,1), Color.fromRGBO(247, 247, 247,1)], // Replace with desired colors
            ),
          ),
        child: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 60),
          children: [
            const SizedBox(height: kToolbarHeight),
            buildTitleArea(),
            const SizedBox(height: 50),
            buildPhoneTextField(),
            const SizedBox(height: 30),
            buildPasswordTextField(context),
            const SizedBox(height: 30),

            buildCheckBoxArea(context),
            const SizedBox(height: 40),

            buildLoginButton(context),
            const SizedBox(height: 30),
            buildOtherLoginText(),
            buildOtherMethod(context),

          ],
        ),
      ),
      )

    );
  }
  Widget buildTitleArea(){
    return Column(
      children: [
        buildTitle(),
        buildTitleLine(),
        buildUserLoginText(),
      ],
    );
  }
  Widget buildUserLoginText(){
    return Padding(
          padding: const EdgeInsets.all(8),
          child: Text(
          "User Login",
      ),
      
  );
  }
  // Build title widget
  Widget buildTitle() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
    _title,
    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          fontFamily: 'LoginFont', // 覆盖字体
        ) ??
        TextStyle(
          fontFamily: 'LoginFont',
        ),
                textAlign: TextAlign.center,

  ),
  
    );
  }

  // Build title line widget
  Widget buildTitleLine() {
    return Align(
      alignment: Alignment.center,
      child: Container(
        color: Colors.black,
        width: 300,
        height: 2,
      ),
    );
  }
  // 用户名
  Widget buildPhoneTextField() {
    return TextFormField(
      keyboardType: TextInputType.phone,
      decoration: const InputDecoration(
        labelText: '用户名',
        prefixIcon: Icon(Icons.person_outline, color: Colors.black,),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return '请输入用户名';
        return null; // 验证通过
      },
      onChanged: (value) {
        setState(() {
          _username = value; // 在 onChanged 中更新 _username
          // debugPrint("username$_username");

        });
      },
    );
  }

  // 密码
  Widget buildPasswordTextField(BuildContext context) {
    return TextFormField(
      obscureText: _isObscure,
      decoration: InputDecoration(
        labelText: '密码',
        prefixIcon: const Icon(Icons.lock_outline, color: Colors.black),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return '请输入密码';
        return null;
      },
            onChanged: (value) {
        setState(() {
          _password = value; // 在 onChanged 中更新 _username
          // debugPrint("password$_password");

        });
      },
      onSaved: (value) => _password = value!,
    );
  }

  // 忘记密码
  Widget buildForgetPasswordText(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Align(
        alignment: Alignment.centerRight,
        child: Row(
          children: [
                      TextButton(
          child: const Text(
            '忘记密码？',
            style: TextStyle(color: Color.fromRGBO(111, 219, 77,1)),
          ),
          onPressed: () {
            Get.offAndToNamed(AppRoutes.ForgetPwdPages);
          },
        ),
        TextButton(
          child: const Text(
            '手机账号登录',
            style: TextStyle(color: Color.fromRGBO(101, 102, 103,1)),
          ),
          onPressed: () {
            // Implement forget password functionality
          },
        ),
          ],
          
        )
      ),
    );
  }

  // Build login button widget
  Widget buildLoginButton(BuildContext context) {
    return Align(
      child:SizedBox(
      height: 55,
      width: 450,
      child: ElevatedButton(
        child: const Text('登录', style: TextStyle(fontSize: 18, color: Color.fromRGBO(87, 107, 116,1))),
        onPressed: () {
          if (_formKey.currentState?.validate() ?? false) {
            _formKey.currentState?.save();
            // 如果没有同意协议
            try {
              if(!_isSelectedAg) 
            CustomToast.showToast(message: '请同意协议',type:ToastMessageType.warning);
            // 登录逻辑
            AuthApi.Login(_username,_password).then((res)async{
              debugPrint("res$res");

              if(res.data['code']==200){
              CustomToast.showToast(message: res.data['msg'],type:ToastMessageType.success);
              await LocalStorage.instance.saveToken(res.data['token']); // 存储token
              var token=await LocalStorage.instance.getToken();
              debugPrint("token$token");
              Get.offAllNamed(AppRoutes.HomePages);
              }else{
              CustomToast.showToast(message: res.data['msg'],type:ToastMessageType.warning);
              }

            });
            } catch (e) {
              debugPrint("$e");
              CustomToast.showToast(message: "网络错误",type:ToastMessageType.error);
            }

          }
        },
        style: ButtonStyle(
          shape:MaterialStateProperty.all(
            RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                        10))),
                        backgroundColor:
            MaterialStateProperty.all(
                Color.fromRGBO(107, 207, 253,1),
        ),
      ),
    )
    )
    );
     
  }
  // 多选框
    Widget buildCheckBoxArea(BuildContext context) {
      return Column(
        children: [
            Row(
                children: [
                  Checkbox(
                    value: _isSelectedPw,
                    onChanged: (bool? newValue) {
                      setState(() {
                        _isSelectedPw = newValue!;
                      });
                    },
                    activeColor: Colors.lightBlue,
                    checkColor: Colors.white,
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
                    fillColor: MaterialStateProperty.resolveWith<Color>((Set<MaterialState> states) {
                      if (states.contains(MaterialState.selected)) {
                        return Colors.lightBlue; // Background color when the checkbox is selected
                      }
                      return Color.fromRGBO(255, 255, 255,1); // Transparent background when the checkbox is not selected
                    }),
                  ),
                  Expanded(
                    child: Text('记住密码'),
                  ),
                  buildForgetPasswordText(context), // This will display the text buttons next to the checkbox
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
    Widget buildOtherLoginText() {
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
    List<Map<String, dynamic>> _loginMethod = [
      {
        "title": "wechat",
        "icon": Icons.wechat,
      },
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _loginMethod.map((item) {
        return IconButton(
          icon: new Icon(item['icon'], color: Color.fromRGBO(96, 209, 81,1),size: 36.0,),
          onPressed: () {
            // Implement other login method functionality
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
