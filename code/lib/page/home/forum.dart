import 'package:bruno/bruno.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

String Img_get(String name) {
  return 'assets/images/$name';
}

class IconFontIcons {
  static const IconData home = IconData(0xe6ca, fontFamily: 'IconFontIcons');
  static const IconData commun = IconData(0xe630, fontFamily: 'IconFontIcons');
  static const IconData thumb = IconData(0xe668, fontFamily: 'IconFontIcons');
  static const IconData add = IconData(0xeb89, fontFamily: 'IconFontIcons');
  static const IconData forward = IconData(0xe63d, fontFamily: 'IconFontIcons');
  static const IconData fork = IconData(0xe609, fontFamily: 'IconFontIcons');
  static const IconData search = IconData(0xe6d2, fontFamily: 'IconFontIcons');
  static const IconData return_ = IconData(0xe601, fontFamily: 'IconFontIcons');
  static const IconData sign = IconData(0xe70f, fontFamily: 'IconFontIcons');
  static const IconData addfre = IconData(0xe6ce, fontFamily: 'IconFontIcons');
  static const IconData person = IconData(0xe685, fontFamily: 'IconFontIcons');
  static const IconData func = IconData(0xeb62, fontFamily: 'IconFontIcons');
  static const IconData launc = IconData(0xe600, fontFamily: 'IconFontIcons');
  static const IconData mark = IconData(0xe679, fontFamily: 'IconFontIcons');
}

class contentWidget extends StatelessWidget {
  var title;
  var image_name;

  String title_del(String title) {
    if (title.contains('\n')) {
      title = title.split("\n") as String;
    } else {
      title = title;
    }
    print(title);
    return title;
  }

  contentWidget(String s, String y,
      {super.key, required this.title, required this.image_name});
  @override
  Widget build(BuildContext context) {
    final photo = Container(
      margin: const EdgeInsets.fromLTRB(10, 10, 0, 0),
      child: Image.asset(
        Img_get(image_name),
        width: 150,
        height: 150,
      ),
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 20,
        ),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            title_del(title),
            style: const TextStyle(fontSize: 8),
          ),
          photo,
        ])
      ],
    );
  }
}

// ignore: camel_case_types
class forum_Widget extends StatelessWidget {
  final flag;
  const forum_Widget({super.key, required this.flag});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 510,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          topWidget(flag: this.flag),
          contentWidget('  为什么天天早八???困...', 'photo1.png',
              title: '  为什么天天早八???困...', image_name: 'photo1.png'),
          const controlWidget()
        ],
      ),
    );
  }
}

class topWidget extends StatelessWidget {
  final flag;
  topWidget({super.key, required this.flag});
  @override
  Widget build(BuildContext context) {
    if (this.flag) {
      return topWidget1();
    } else {
      return topWidget2();
    }
  }
}

// ignore: camel_case_types
class topWidget1 extends StatelessWidget {
  final avater = Container(
    margin: const EdgeInsets.fromLTRB(10, 10, 0, 0),
    child: Image.asset(
      Img_get("avater.png"),
      width: 60,
      height: 60,
    ),
  );
  final information = const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Text(
        "一支小海豚",
        style: TextStyle(color: Color(0xff3D3D3D), fontSize: 15),
      ),
      Text("2020级计算机科学与技术三班",
          style: TextStyle(color: Color(0xff858585), fontSize: 8)),
      Text("发布时间: 2023年12月13日14:18",
          style: TextStyle(color: Color(0xff858585), fontSize: 8))
    ],
  );
  final right_button = const IconButton(
    onPressed: null,
    icon: Icon(Icons.more_vert),
    disabledColor: Color.fromARGB(255, 0, 0, 0),
  );

  topWidget1({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        avater,
        SizedBox(
          width: 20,
        ),
        information,
        Spacer(),
        right_button
      ],
    );
  }
}

class topWidget2 extends StatelessWidget {
  final t1 = const Text(
    "动态",
    style: TextStyle(color: Color(0xffFF1212), fontSize: 20),
  );
  final t2 = const Text("广场可见",
      style: TextStyle(color: Color(0xff858585), fontSize: 8));
  final t3 = const Text("2023/12/10/18：09",
      style: TextStyle(color: Color(0xff858585), fontSize: 8));

  final right_button = const IconButton(
    onPressed: null,
    icon: Icon(Icons.more_vert),
    disabledColor: Color.fromARGB(255, 0, 0, 0),
  );

  topWidget2({super.key});
  @override
  Widget build(BuildContext context) {
    final box1 = Column(
      children: [
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            t3,
            const SizedBox(
              width: 80,
            ),
            t2
          ],
        )
      ],
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        t1,
        const SizedBox(
          width: 5,
        ),
        box1,
        Spacer(),
        right_button
      ],
    );
  }
}

class controlWidget extends StatelessWidget {
  const controlWidget({super.key});
  @override
  Widget build(BuildContext context) {
    Row iconsym = const Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(onPressed: null, icon: Icon(IconFontIcons.forward)),
        Text("转发", style: TextStyle(color: Color(0xff3D3D3D), fontSize: 12)),
        SizedBox(
          width: 200,
        ),
        IconButton(onPressed: null, icon: Icon(IconFontIcons.thumb)),
        Text("点赞", style: TextStyle(color: Color(0xff3D3D3D), fontSize: 12)),
        SizedBox(
          width: 30,
        ),
        IconButton(onPressed: null, icon: Icon(IconFontIcons.mark)),
        Text("评论", style: TextStyle(color: Color(0xff3D3D3D), fontSize: 12)),
      ],
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 20,
        ),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(
              height: 10,
              width: 20,
              child: IconButton(
                onPressed: null,
                icon: Icon(Icons.location_on),
                padding: EdgeInsets.all(0),
              ),
            ),
            Text('温州理工学院（滨海校区）学生公寓 >',
                style: TextStyle(color: Color(0xff8D8686), fontSize: 12)),
          ]),
          iconsym,
        ])
      ],
    );
  }
}
