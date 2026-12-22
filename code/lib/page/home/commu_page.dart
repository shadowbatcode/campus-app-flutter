import 'package:bruno/bruno.dart';
import 'package:flutter/material.dart';
import 'package:mental_app/components/home/Bottom.dart';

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

// ignore: camel_case_types
class commu_Widget extends StatelessWidget {
  const commu_Widget({super.key});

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
                      choWidget(),
                      const SizedBox(
                          width: 800,
                          child: BrnSearchText(
                            innerColor: Color(0xffE7E7E7),
                          )),
                      friendWidget()
                    ],
                  ),
                )),
            bottomNavigationBar: BottomBar(pages: 3)));
  }
}

// ignore: camel_case_types
class choWidget extends StatelessWidget {
  final right_button = const IconButton(
    onPressed: null,
    icon: Icon(IconFontIcons.addfre),
    disabledColor: Color(0xff2A59B7),
  );
  final t1 = const Text("通讯录",
      style: TextStyle(
          color: Color(
            0xff3D3D3D,
          ),
          fontSize: 22));
  final t2 = const Text("聊天",
      style: TextStyle(
          color: Color(
            0xff3D3D3D,
          ),
          fontSize: 22));
  choWidget({super.key});
  @override
  Widget build(BuildContext context) {
    final boxInfor = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 120,
        ),
        t1,
        const SizedBox(
          width: 130,
        ),
        t2,
        Spacer(),
        right_button,
        const SizedBox(
          width: 10,
        )
      ],
    );
    final content = SizedBox(
        child: Column(children: [
      const SizedBox(
        height: 15,
      ),
      boxInfor
    ]));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [content],
    );
  }
}

class friendWidget extends StatelessWidget {
  final p1 = person(
    ava_name: "avater.png",
    name: "一只小海豚",
    text1: "对啊，还是到时候再说",
  );
  final b1 = const TextButton(
      style: ButtonStyle(
        backgroundColor: MaterialStatePropertyAll(Color(0xffE50101)),
        shape: MaterialStatePropertyAll(CircleBorder()),
      ),
      onPressed: null,
      child: Text(
        "2",
        style: TextStyle(color: Color(0xffffffff), fontSize: 15),
      ));
  final end_text = const Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: 130,
      ),
      Text(
        "哎呀！到头啦~快去聊天吧！",
        style: TextStyle(color: Color(0xff6B7E9B), fontSize: 15),
      )
    ],
  );
  friendWidget({super.key});
  @override
  Widget build(BuildContext context) {
    final t1 = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(
        height: 10,
      ),
      const Text(
        "2023/12/10/15:23",
        style: TextStyle(color: Color(0xff95ACC2), fontSize: 12),
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const SizedBox(
            width: 120,
          ),
          b1
        ],
      )
    ]);

    final box1 = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        p1,
        const SizedBox(
          width: 100,
        ),
        t1
      ],
    );
    return SizedBox(
        width: 800,
        height: 550,
        child: Card(
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
          color: Color.fromARGB(255, 255, 255, 255),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [box1, end_text],
          ),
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
          style: const TextStyle(color: Color(0xff123090), fontSize: 23),
        ),
        Text(text1,
            style: const TextStyle(color: Color(0xff858585), fontSize: 12)),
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
