import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
enum ToastMessageType {
  normal,
  warning,
  success,
  error,
}

class CustomToast {
  static FToast fToast = FToast();

  static void init(BuildContext context) {
    fToast.init(context);
  }

  static void showToast({
    required String message,
    ToastMessageType type = ToastMessageType.normal,
    Duration duration = const Duration(seconds: 2),
  }) {
    Color backgroundColor;
    IconData icon;

    // 根据消息框类型选择背景颜色和图标
    switch (type) {
      case ToastMessageType.normal:
        backgroundColor = Colors.greenAccent;
        icon = Icons.check;
        break;
      case ToastMessageType.warning:
        backgroundColor = Colors.yellow;
        icon = Icons.warning;
        break;
      case ToastMessageType.success:
        backgroundColor = Colors.green;
        icon = Icons.check_circle;
        break;
      case ToastMessageType.error:
        backgroundColor = Colors.red;
        icon = Icons.error;
        break;
    }

    Widget toast = Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.0),
        color: backgroundColor,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon),
          SizedBox(
            width: 12.0,
          ),
          Text(message),
        ],
      ),
    );

    fToast.showToast(
      child: toast,
      toastDuration: duration,
      positionedToastBuilder: (context, child) {
        return Positioned(
          child: child,
          bottom: 16.0, // 调整底部位置
          left: 0,
          right: 0, // 使Toast水平居中
        );
      },
    );
  }
}
