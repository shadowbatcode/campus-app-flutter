import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_app/router/AppRoutes.dart';

class BottomBar extends StatefulWidget {
  final pages;
  BottomBar({super.key, required this.pages});
  @override
  _State createState() => _State(this.pages, currentIndex: this.pages);
}

class _State extends State<BottomBar> with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  final pages;
  _State(this.pages, {required this.currentIndex});

  void onTapChanged(int value) {
    setState(() {
      currentIndex = value;
      switch (currentIndex) {
        case 0:
          Get.toNamed(AppRoutes.HomePages);
          break;
        case 1:
          Get.toNamed(AppRoutes.FunctionPages);
          break;
        case 2:
          Get.toNamed(AppRoutes.ReleasePages);
          break;
        case 3:
          Get.toNamed(AppRoutes.CommunicationPages);
          break;
        case 4:
          Get.toNamed(AppRoutes.AdminPages);
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    currentIndex = this.currentIndex;
    return BottomNavigationBar(
      selectedItemColor: Color(0xff000000),
      unselectedItemColor: Color(0xff767676),
      showUnselectedLabels: true,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: '首页'),
        BottomNavigationBarItem(icon: Icon(Icons.control_point), label: '功能'),
        BottomNavigationBarItem(icon: Icon(Icons.control_point), label: '发布'),
        BottomNavigationBarItem(icon: Icon(Icons.control_point), label: '聊天'),
        BottomNavigationBarItem(icon: Icon(Icons.control_point), label: '我'),
      ],
      currentIndex: currentIndex,
      onTap: onTapChanged,
    );
  }
}
