import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:mental_app/router/AppRoutes.dart';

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

// ignore: camel_case_types
class release_Widget extends StatelessWidget {
  const release_Widget({super.key});

  String get pages => AppRoutes.HomePages;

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
                      const Row(children: [
                        IconButton(
                            onPressed: null,
                            icon: Icon(
                              IconFontIcons.return_,
                              color: Color(0xff90B3EE),
                            )),
                        SizedBox(
                          width: 230,
                        ),
                        SizedBox(
                            width: 100,
                            height: 50,
                            child: TextButton(
                                onPressed: null,
                                child: Text(
                                  "存为草稿",
                                  style: TextStyle(
                                      color: Color(0xff274561), fontSize: 18),
                                ))),
                        SizedBox(
                            width: 100,
                            height: 50,
                            child: TextButton(
                                onPressed: null,
                                child: Text(
                                  "确认发布",
                                  style: TextStyle(
                                      color: Color(0xff274561), fontSize: 18),
                                ))),
                      ]),
                      Container(
                          margin: const EdgeInsets.all(20),
                          child: const TextField(
                            maxLines: 15,
                            style: TextStyle(
                                color: Color(0xff4C7EAD), fontSize: 15),
                            decoration: InputDecoration(
                                border: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(20)),
                                    borderSide: BorderSide(
                                        color: Color(0xffFFFFFF), width: 0.5)),
                                labelStyle: TextStyle(
                                    color: Color(0xff4C7EAD), fontSize: 20),
                                labelText: "请输入内容..."),
                          )),
                      photoWidget(),
                      const SizedBox(
                        height: 10,
                      ),
                      itemWidget()
                    ],
                  ),
                ))));
  }
}

// ignore: camel_case_types
class photoWidget extends StatelessWidget {
  final p1 = const SizedBox(
      width: 150,
      height: 150,
      child: TextButton(
          onPressed: null,
          child: Text(
            "图片/视频",
            style: TextStyle(color: Color(0xff274561), fontSize: 18),
          )));
  final p2 = const SizedBox(
      width: 150,
      height: 150,
      child: IconButton(onPressed: null, icon: Icon(Icons.add)));
  photoWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 20,
        ),
        p1,
        const SizedBox(
          width: 20,
        ),
        p2
      ],
    );
  }
}

class itemWidget extends StatefulWidget {
  @override
  itemsWidget createState() => itemsWidget();
}

class itemsWidget extends State<itemWidget> {
  int c1_index = 1;
  int c3_index = 1;
  List<Color> colorlis = [Color(0xffffffff), Color(0xff000000)];

  @override
  Widget build(BuildContext context) {
    var c1 = Container(
        width: 20,
        height: 20,
        //decoration: BoxDecoration(color: colorlis[c1_index]),
        child: Radio(
            toggleable: true,
            value: c1_index,
            groupValue: 1,
            onChanged: (value) {
              c1_index = 1;
              setState(() {});
            }));

    var c2 = Container(
        width: 20,
        height: 20,
        //decoration: BoxDecoration(color: colorlis[(c1_index + 1) % 2]),
        child: Radio(
            toggleable: true,
            value: (c1_index + 1) % 2,
            groupValue: 1,
            onChanged: (value) {
              c1_index = 0;
              setState(() {});
            }));
    var row1 = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 20,
        ),
        c1,
        const SizedBox(
          width: 5,
        ),
        const Align(
            heightFactor: 0.8,
            alignment: Alignment.bottomLeft,
            child: Text(
              "动态",
              style: TextStyle(color: Color(0xff274561), fontSize: 20),
            )),
        const SizedBox(
          width: 20,
        ),
        c2,
        const SizedBox(
          width: 5,
        ),
        const Align(
            heightFactor: 0.8,
            alignment: Alignment.bottomLeft,
            child: Text(
              "吐槽",
              style: TextStyle(color: Color(0xff274561), fontSize: 20),
            )),
        const SizedBox(
          width: 150,
        ),
      ],
    );
    var c3 = Container(
        width: 20,
        height: 20,
        //decoration: BoxDecoration(color: colorlis[c3_index]),
        child: Radio(
            toggleable: true,
            value: c3_index,
            groupValue: 1,
            onChanged: (value) {
              c3_index = 1;
              setState(() {});
            }));

    var c4 = Container(
        width: 20,
        height: 20,
        //decoration: BoxDecoration(color: colorlis[(c3_index + 1) % 2]),
        child: Radio(
            toggleable: true,
            value: (c3_index + 1) % 2,
            groupValue: 1,
            onChanged: (value) {
              c1_index = 0;
              setState(() {});
            }));
    var row2 = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 20,
        ),
        c3,
        const SizedBox(
          width: 5,
        ),
        const Align(
            heightFactor: 0.8,
            alignment: Alignment.bottomLeft,
            child: Text(
              "公开",
              style: TextStyle(color: Color(0xff274561), fontSize: 20),
            )),
        const SizedBox(
          width: 20,
        ),
        c4,
        const SizedBox(
          width: 5,
        ),
        const Align(
            heightFactor: 0.8,
            alignment: Alignment.bottomLeft,
            child: Text(
              "匿名",
              style: TextStyle(color: Color(0xff274561), fontSize: 20),
            )),
        const SizedBox(
          width: 150,
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [row1, row2],
    );
  }
}
