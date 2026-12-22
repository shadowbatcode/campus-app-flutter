import 'package:bruno/bruno.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

String Img_get(String name) {
  return 'assets/images/$name';
}


class PostContent extends StatelessWidget {
  const PostContent({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 8),
          const Icon(Icons.image_outlined, size: 96, color: Colors.blueGrey),
        ],
      ),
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
          const PostContent(title: '明天早八，有人一起去图书馆吗？'),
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
      Img_get("dolphin.png"),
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
      Text("示例班级",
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
    const iconsym = Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        IconButton(onPressed: null, icon: Icon(Icons.share_outlined)),
        Text("转发", style: TextStyle(color: Color(0xff3D3D3D), fontSize: 12)),
        SizedBox(width: 8),
        IconButton(onPressed: null, icon: Icon(Icons.thumb_up_outlined)),
        Text("点赞", style: TextStyle(color: Color(0xff3D3D3D), fontSize: 12)),
        SizedBox(width: 8),
        IconButton(onPressed: null, icon: Icon(Icons.chat_bubble_outline)),
        Text("评论", style: TextStyle(color: Color(0xff3D3D3D), fontSize: 12)),
      ],
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 20,
        ),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
            Text('校园广场 >',
                style: TextStyle(color: Color(0xff8D8686), fontSize: 12)),
          ]),
          iconsym,
        ]))
      ],
    );
  }
}
