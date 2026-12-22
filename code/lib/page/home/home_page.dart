import 'package:flutter/material.dart';
import 'forum.dart';
import 'package:mental_app/utils/utils.dart';
import 'package:get/get.dart';
import 'package:mental_app/router/AppRoutes.dart';
import 'package:mental_app/components/home/Bottom.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // 将长度设置为与TabBar中的标签数量一致
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void onTapChanged(int value) {
    setState(() {
      currentIndex = value;
      switch (currentIndex) {
        case 1:
          Get.toNamed(AppRoutes.HomePages);
          break;
        case 2:
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          titleSpacing: 0,
          title: FittedBox(fit: BoxFit.scaleDown, child: Row(children: <Widget>[
            TextButton(
                onPressed: (){},
                autofocus: true,
                style: ButtonStyle(
                    textStyle:MaterialStateProperty.resolveWith((states) {
                      if(states.contains(MaterialState.pressed)){
                        return TextStyle(color: Color(0xff808080), fontSize: 20);
                      }
                      else
                      {
                        return TextStyle(color: Color(0xff000000), fontSize: 15);
                      }
                    }),
                ),
                child: Text('关注',)),
            TextButton(
                onPressed: (){},
                autofocus: true,
                style: ButtonStyle(
                  textStyle:MaterialStateProperty.resolveWith((states) {
                    if(states.contains(MaterialState.pressed)){
                      return TextStyle(color: Color(0xff808080), fontSize: 20);
                    }
                    else
                    {
                      return TextStyle(color: Color(0xff000000), fontSize: 15);
                    }
                  }),
                ),
                child: Text('校园',)),
            TextButton(
                onPressed: (){},
                autofocus: true,
                style: ButtonStyle(
                  textStyle:MaterialStateProperty.resolveWith((states) {
                    if(states.contains(MaterialState.pressed)){
                      return TextStyle(color: Color(0xff808080), fontSize: 20);
                    }
                    else
                    {
                      return TextStyle(color: Color(0xff000000), fontSize: 15);
                    }
                  }),
                ),
                child: Text('广场',)),
            TextButton(
                onPressed: (){},
                autofocus: true,
                style: ButtonStyle(
                  textStyle:MaterialStateProperty.resolveWith((states) {
                    if(states.contains(MaterialState.pressed)){
                      return TextStyle(color: Color(0xff808080), fontSize: 20);
                    }
                    else
                    {
                      return TextStyle(color: Color(0xff000000), fontSize: 15);
                    }
                  }),
                ),
                child: Text('群组',)),

            SizedBox(width: 5),
            IconButton(
              padding: EdgeInsets.all(0),
              onPressed: null,
              icon: Icon(Icons.search, color: Color(0xffD8D8D8), size: 35),
            ),
            SizedBox(width: 20)
          ])),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(56.0), // 设置首选高度
            child: TabBar(
              labelStyle: TextStyle(fontSize: 14),
              labelColor: Color(0xffFFFFFF),
              isScrollable: true,
              controller: _tabController,
              indicator: BoxDecoration(color: Color(0xffABEDFF),borderRadius: BorderRadius.all(Radius.circular(10)) ,
              ),
              unselectedLabelColor: Color(0xff808080),
              tabs: const [
                Tab(text: ' 最新发布 '),
                Tab(text: '   热榜   '),
                Tab(text: '   推荐   '),
                Tab(text: '   吐槽   '),
                Tab(text: ' 匿名社区 '),
              ],
            ),
          ),
        ),
        body: const SingleChildScrollView(child: forum_Widget(flag: true)),
        bottomNavigationBar: BottomBar(pages: 0));
  }
}
