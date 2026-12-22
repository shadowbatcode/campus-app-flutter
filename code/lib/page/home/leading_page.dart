import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_app/router/AppRoutes.dart';
import 'package:dots_indicator/dots_indicator.dart';

int _index = 0;
final PageController _controller = PageController();

// ImageWidget Component
class ImageWidget extends StatelessWidget {
  final String imageName;
  final String text;
  final int pages;

  const ImageWidget(
      {Key? key,
      required this.imageName,
      required this.text,
      required this.pages})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: () {
            if (this.pages == 2) {
              Get.toNamed(AppRoutes.HomePages);
            } else {
              _index = this.pages + 1;
              _controller.jumpToPage(_index);
            }
          }, // Define the onTap action if needed
        ),
        Align(
          heightFactor: 2,
          alignment: Alignment.center,
          child: Image.asset('assets/images/$imageName'),
        ),
        Visibility(
          visible: pages==2,
          child:
              Align(
                heightFactor: 13,
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  height: 45,
                  width: 130,
                  child:TextButton(
                    onPressed: (){
                      Get.toNamed(AppRoutes.HomePages);
                    },
                    style: ButtonStyle(
                      backgroundColor: MaterialStatePropertyAll(Color(0xffFF8D60)),
                      shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3))),
                    ),              
                    child: Text(
                      "立即进入",
                      style: TextStyle(color: Color(0xffffffff), fontSize: 15),
                      )
                    )
                  )
                )),          
        Align(
          heightFactor: 12,
          alignment: Alignment.bottomCenter,
          child: Text(
            text,
            style: const TextStyle(color: Color(0xff3D3D3D), fontSize: 30),
          ),
        ),
      ],
    );
  }
}

// LeadingPage Component
class LeadingPage extends StatefulWidget {
  @override
  _LeadingPageState createState() => _LeadingPageState();
}

class _LeadingPageState extends State<LeadingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        scrollDirection: Axis.horizontal,
        reverse: false,
        onPageChanged: (value) {
          setState(() {
            _index = value;
          });
        },
        controller: _controller,
        pageSnapping: true,
        physics: const ClampingScrollPhysics(),
        children: [
          ImageWidget(imageName: 'leading_1.png', text: '随时随地社交与娱乐', pages: 0),
          ImageWidget(imageName: 'leading_2.png', text: '多种功能使用与服务', pages: 1),
          ImageWidget(imageName: 'leading_3.png', text: '线上线下授课与课程', pages: 2),
          // Add your last page here with the TextButton
        ],
      ),
      bottomNavigationBar: DotsIndicator(
        dotsCount: 3,
        position: _index,
        onTap: (value) {
          setState(() {
            _index = value as int;
            _controller.jumpToPage(_index);
          });
        },
      ),
    );
  }
}

// NavFrame Component
class NavFrame extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LeadingPage(),
    );
  }
}
