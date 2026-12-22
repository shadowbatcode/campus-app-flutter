import 'package:bruno/bruno.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mental_app/components/home/Bottom.dart';
import 'forum.dart';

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

String Img_get(String name) {
  return 'assets/images/$name';
}

// ignore: camel_case_types
class admin_Widget extends StatelessWidget {
  const admin_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
            body: Align(
                child: SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          height: 346,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.87),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xffDEDEDE),
                                  Color(0xffEFEFEF),
                                  Color(0xffF9F9F9),
                                ],
                                tileMode: TileMode.decal,
                              )),
                          child: Column(children: [
                            attrWidget(),
                            const SizedBox(
                              height: 20,
                            ),
                            adminWidget(),
                          ])),
                      text_widget(),
                      const forum_Widget(flag: false)
                    ],
                  ),
                )),
            bottomNavigationBar: BottomBar(pages: 4)));
  }
}

class text_widget extends StatelessWidget {
  final bo1 = Container(
    width: 130,
    height: 94,
    child: const Column(
      children: [
        SizedBox(
          height: 20,
        ),
        Text(
          "0",
          style: TextStyle(color: Color(0xff3D3D3D), fontSize: 20),
        ),
        Text(
          "获赞",
          style: TextStyle(color: Color(0xff3D3D3D), fontSize: 15),
        )
      ],
    ),
  );
  final bo2 = Container(
    width: 116,
    height: 94,
    child: const Column(
      children: [
        SizedBox(
          height: 20,
        ),
        Text(
          "0",
          style: TextStyle(color: Color(0xff3D3D3D), fontSize: 20),
        ),
        Text(
          "朋友",
          style: TextStyle(color: Color(0xff3D3D3D), fontSize: 15),
        )
      ],
    ),
  );
  final bo3 = Container(
    width: 116,
    height: 94,
    child: const Column(
      children: [
        SizedBox(
          height: 20,
        ),
        Text(
          "0",
          style: TextStyle(color: Color(0xff3D3D3D), fontSize: 20),
        ),
        Text(
          "关注",
          style: TextStyle(color: Color(0xff3D3D3D), fontSize: 15),
        )
      ],
    ),
  );
  final bo4 = Container(
    width: 116,
    height: 94,
    child: const Column(
      children: [
        SizedBox(
          height: 20,
        ),
        Text(
          "0",
          style: TextStyle(color: Color(0xff3D3D3D), fontSize: 20),
        ),
        Text(
          "粉丝",
          style: TextStyle(color: Color(0xff3D3D3D), fontSize: 15),
        )
      ],
    ),
  );
  final b1 = const TextButton(
      onPressed: null,
      child:
          Text("全部", style: TextStyle(color: Color(0xff3D3D3D), fontSize: 23)));
  final b2 = const TextButton(
      onPressed: null,
      child:
          Text("动态", style: TextStyle(color: Color(0xff3D3D3D), fontSize: 23)));
  final b3 = const TextButton(
      onPressed: null,
      child:
          Text("匿名", style: TextStyle(color: Color(0xff3D3D3D), fontSize: 23)));
  final b4 = const TextButton(
      onPressed: null,
      child:
          Text("吐槽", style: TextStyle(color: Color(0xff3D3D3D), fontSize: 23)));
  text_widget({super.key});
  @override
  Widget build(BuildContext context) {
    const lines = Column(
      children: [
        Text(" "),
        Text(" "),
        Text(
          "|",
          style: TextStyle(color: Color(0xffD8D8D8), fontSize: 20),
        ),
        Text(" "),
        Text(" ")
      ],
    );
    final c1 = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [b1, b2, b3, b4],
    );
    final c2 = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [bo1, lines, bo2, lines, bo3, lines, bo4],
    );
    return Column(
      children: [c2, c1],
    );
  }
}

// ignore: camel_case_types
class attrWidget extends StatelessWidget {
  final t1 = const Text("人格:",
      style: TextStyle(color: Color(0xff3D3D3D), fontSize: 20));
  final t2 = const Text("心理指数：",
      style: TextStyle(
        color: Color(0xff3D3D3D),
        fontSize: 10,
      ));
  final t3 = const Text("❤️❤️❤️❤️❤️",
      style: TextStyle(color: Color.fromARGB(255, 255, 30, 0), fontSize: 10));
  final t4 = const Text("人品值： 200",
      style: TextStyle(color: Color(0xff3D3D3D), fontSize: 10));
  final icon1 = const SizedBox(width: 7,child:Icon(IconFontIcons.sign));
  final b1 = const TextButton(
      onPressed: null,
      child:
          Text("设置", style: TextStyle(color: Color(0xff3D3D3D), fontSize: 15)));

  attrWidget({super.key});
  @override
  Widget build(BuildContext context) {
    var box1 = Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        t1,
        const SizedBox(
          width: 60,
        ),
        t2,
        t3,
        const SizedBox(
          width: 10,
        ),
        t4,
        const SizedBox(
          width: 15,
        ),
        icon1,
        b1
      ],
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(
          width: 10,
        ),
        box1
      ],
    );
  }
}

class adminWidget extends StatelessWidget {
  final avater = Container(
    margin: const EdgeInsets.fromLTRB(10, 10, 0, 0),
    child: Image.asset(
      Img_get("avater.png"),
      width: 138,
      height: 138,
    ),
  );

  final right_button = const IconButton(
    onPressed: null,
    icon: Icon(Icons.more_vert),
    disabledColor: Color.fromARGB(255, 0, 0, 0),
  );

  adminWidget({super.key});
  @override
  Widget build(BuildContext context) {
    final box1 = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        avater,
        const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(
            width: 20,
          ),
          Text(
            "一只小海豚",
            style: TextStyle(color: Color(0xff3D3D3D), fontSize: 20),
          ),
          IconButton(onPressed: null, icon: Icon(IconFontIcons.mark))
        ])
      ],
    );
    final box2 = Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(
        width: 180,
      ),
      box1,
      const SizedBox(
        width: 80,
      ),
      const Text(
        "IP属地：浙江",
        style: TextStyle(color: Color(0xff3D3D3D), fontSize: 8),
      ),
    ]);
    return box2;
  }
}
