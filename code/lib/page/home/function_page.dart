import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mental_app/components/home/Bottom.dart';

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
}

String Img_get(String name) {
  return 'assets/images/$name';
}

// ignore: camel_case_types
class function_Widget extends StatelessWidget {
  const function_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
            body: Align(
                heightFactor: 0.8,
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: 510,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      topWidget(),
                      function1(),
                      const SizedBox(
                        height: 20,
                      ),
                      function2(),
                      const SizedBox(
                        height: 20,
                      ),
                      socialWidget()
                    ],
                  ),
                )),
            bottomNavigationBar: BottomBar(pages: 1)));
  }
}

// ignore: camel_case_types
class topWidget extends StatelessWidget {
  final right_button = const IconButton(
    onPressed: null,
    icon: Icon(Icons.more_vert),
    disabledColor: Color.fromARGB(255, 0, 0, 0),
  );
  final mind_index = const Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: 24,
      ),
      Text(
        "心理指数:  ",
        style: TextStyle(
            color: Color(0xff4F6FDC), fontSize: 10, fontFamily: "FontNor"),
      ),
      Text(
        "❤️❤️❤️❤️❤️",
        style: TextStyle(color: Color.fromARGB(255, 255, 3, 3), fontSize: 12),
      ),
      SizedBox(
        width: 25,
      ),
      Text(
        "人品值： 200",
        style: TextStyle(color: Color(0xff4F6FDC), fontSize: 10),
      ),
    ],
  );

  topWidget({super.key});
  @override
  Widget build(BuildContext context) {
    final boxInfor =
        person(ava_name: "avater.png", name: "一只小海豚", text1: "2022级计算机科学与技术三班");
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        boxInfor,
        mind_index,
        const SizedBox(
          height: 20,
        )
      ],
    );
  }
}

class function1 extends StatelessWidget {
  final t1 = SizedBox(
      height: 170,
      width: 220,
      child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.87),
              gradient: const LinearGradient(
                colors: [
                  Color(0xff4072D6),
                  Color(0xff4097D6),
                  Color(0xff4FC7EF),
                  Color(0xffB5F8FF)
                ],
                tileMode: TileMode.decal,
              )),
          child: const TextButton(
              onPressed: null,
              child: Text(
                "一起约",
                style: TextStyle(
                    color: Color(0xff3D3D3D),
                    fontSize: 40,
                    fontFamily: "Fontfine"),
              ))));
  final t2 = SizedBox(
      height: 100,
      width: 220,
      child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.87),
              gradient: const LinearGradient(colors: [
                Color(0xff7D43D4),
                Color(0xffA067F4),
                Color(0xff8667F4),
                Color(0xff7E5BFC)
              ], tileMode: TileMode.decal)),
          child: const TextButton(
              onPressed: null,
              child: Text(
                "活动组织",
                style: TextStyle(
                    color: Color(0xff3D3D3D),
                    fontSize: 40,
                    fontFamily: "Fontfine"),
              ))));
  final t3 = SizedBox(
      height: 136,
      width: 220,
      child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.87),
              gradient: const LinearGradient(colors: [
                Color(0xff60BF20),
                Color(0xff74CE38),
                Color(0xff74CE38),
                Color(0xff94FF4C)
              ], tileMode: TileMode.decal)),
          child: const TextButton(
              onPressed: null,
              child: Text(
                "漂流瓶",
                style: TextStyle(
                    color: Color(0xff3D3D3D),
                    fontSize: 40,
                    fontFamily: "Fontfine"),
              ))));
  final t4 = SizedBox(
      height: 50,
      width: 220,
      child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.87),
              gradient: const LinearGradient(colors: [
                Color(0xffED3131),
                Color(0xffF93131),
                Color(0xffFF5F5F),
                Color(0xffFF6C6C)
              ], tileMode: TileMode.decal)),
          child: const TextButton(
              onPressed: null,
              child: Text(
                "盲盒交流",
                style: TextStyle(
                    color: Color(0xff3D3D3D),
                    fontSize: 30,
                    fontFamily: "Fontfine"),
              ))));
  final t5 = SizedBox(
      height: 50,
      width: 220,
      child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.87),
              gradient: const LinearGradient(colors: [
                Color(0xff0FBF70),
                Color(0xff25EA91),
                Color(0xff25EA91),
                Color(0xff3EEB9D),
                Color(0xff1ADB84)
              ], tileMode: TileMode.decal)),
          child: const TextButton(
              onPressed: null,
              child: Text(
                "盲盒CP",
                style: TextStyle(
                    color: Color(0xff3D3D3D),
                    fontSize: 30,
                    fontFamily: "Fontfine"),
              ))));
  final t6 = SizedBox(
      height: 66,
      width: 220,
      child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.87),
              gradient: const LinearGradient(colors: [
                Color(0xff9224AA),
                Color(0xffC727EB),
                Color(0xffDC42FF),
                Color(0xffFD87FF)
              ], tileMode: TileMode.decal)),
          child: const TextButton(
              onPressed: null,
              child: Text(
                "相亲角",
                style: TextStyle(
                    color: Color(0xff3D3D3D),
                    fontSize: 40,
                    fontFamily: "Fontfine"),
              ))));
  function1({super.key});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: 500,
        height: 380,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              width: 16,
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SizedBox(
                height: 18,
              ),
              t1,
              const SizedBox(
                height: 30,
              ),
              t6,
              const SizedBox(
                height: 30,
              ),
              t4
            ]),
            const SizedBox(
              width: 24,
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SizedBox(
                height: 18,
              ),
              t2,
              const SizedBox(
                height: 30,
              ),
              t3,
              const SizedBox(
                height: 30,
              ),
              t5
            ]),
          ],
        ));
  }
}

class function2 extends StatelessWidget {
  final f1 = SizedBox(
      height: 60,
      width: 100,
      child: TextButton(
          style: ButtonStyle(
              shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10))),
              backgroundColor:
                  const MaterialStatePropertyAll(Color(0xffD8D8D8))),
          onPressed: null,
          child: const Text(
            "AI伴侣",
            style: TextStyle(
                color: Color(0xff3D3D3D), fontSize: 20, fontFamily: "Fontfine"),
          )));
  final f2 = SizedBox(
      height: 60,
      width: 100,
      child: TextButton(
          style: ButtonStyle(
              shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10))),
              backgroundColor:
                  const MaterialStatePropertyAll(Color(0xffD8D8D8))),
          onPressed: null,
          child: const Text(
            "人格测试",
            style: TextStyle(
                color: Color(0xff3D3D3D), fontSize: 20, fontFamily: "Fontfine"),
          )));
  final f3 = SizedBox(
      height: 60,
      width: 100,
      child: TextButton(
          style: ButtonStyle(
              shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10))),
              backgroundColor:
                  const MaterialStatePropertyAll(Color(0xffD8D8D8))),
          onPressed: null,
          child: const Text(
            "塔罗牌",
            style: TextStyle(
                color: Color(0xff3D3D3D), fontSize: 20, fontFamily: "Fontfine"),
          )));
  function2({super.key});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: 500,
        height: 80,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 10,
            ),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SizedBox(
                width: 38,
              ),
              f1,
              const SizedBox(
                width: 60,
              ),
              f2,
              const SizedBox(
                width: 60,
              ),
              f3
            ]),
          ],
        ));
  }
}

class socialWidget extends StatelessWidget {
  final avater2 = Container(
    margin: const EdgeInsets.fromLTRB(10, 10, 0, 0),
    child: Image.asset(
      Img_get("avater.png"),
      width: 50,
      height: 50,
    ),
  );
  final information = const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      SizedBox(
        height: 10,
      ),
      Text(
        "会飞的鱼",
        style: TextStyle(color: Color(0xff766A6A), fontSize: 15),
      ),
      SizedBox(
        height: 10,
      ),
      SizedBox(
          width: 200,
          child: Text("要不要一起出去玩啊？可以去爬山看日出，还可以去逛街！",
              style: TextStyle(color: Color(0xff3D3D3D), fontSize: 10))),
    ],
  );
  socialWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 10,
            ),
            Text(
              "一起约列表",
              style: TextStyle(color: Color(0xff0B506B), fontSize: 20),
            ),
            Spacer(),
            Text(
              "人数 1/3",
              style: TextStyle(color: Color(0xff3D3D3D), fontSize: 15),
            ),
            SizedBox(
              width: 20,
            )
          ],
        ),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          avater2,
          const SizedBox(
            width: 5,
          ),
          information,
          const Spacer(),
          Row(children: [
            const SizedBox(
              height: 100,
            ),
            TextButton(
              style: ButtonStyle(
                  shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10))),
                  backgroundColor:
                      const MaterialStatePropertyAll(Color(0xffFF5555))),
              onPressed: null,
              child: const Text(
                "加入",
                style: TextStyle(
                    color: Color(0xffFFFFFF),
                    fontSize: 12,
                    fontFamily: "FontZKU"),
              ),
            )
          ]),
          const SizedBox(
            width: 10,
          )
        ])
      ],
    ));
  }
}

class person extends StatelessWidget {
  String ava_name;
  String name;
  String text1;
  person(
      {super.key,
      required this.ava_name,
      required this.name,
      required this.text1});
  @override
  Widget build(BuildContext context) {
    final avater = Container(
      margin: const EdgeInsets.fromLTRB(10, 10, 0, 0),
      child: Image.asset(
        Img_get(ava_name),
        width: 60,
        height: 60,
      ),
    );
    final information = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SizedBox(
          height: 10,
        ),
        Text(
          name,
          style: const TextStyle(
            color: Color(0xff000000),
            fontSize: 20,
          ),
        ),
        Text(text1,
            style: const TextStyle(
              color: Color(0xff858585),
              fontSize: 13,
            )),
      ],
    );
    final boxInfor = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        avater,
        const SizedBox(
          width: 5,
        ),
        information
      ],
    );
    return boxInfor;
  }
}
