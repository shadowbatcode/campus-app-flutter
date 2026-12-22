import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../router/AppRoutes.dart';

class LeadingPage extends StatefulWidget {
  const LeadingPage({super.key});

  @override
  State<LeadingPage> createState() => _LeadingPageState();
}

class _LeadingPageState extends State<LeadingPage> {
  static const captions = ['随时随地社交与娱乐', '多种功能使用与服务', '线上线下授课与课程'];
  final controller = PageController();
  int current = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final last = current == captions.length - 1;
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: PageView.builder(
              controller: controller,
              itemCount: captions.length,
              onPageChanged: (index) => setState(() => current = index),
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.all(32),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Flexible(child: Image.asset('assets/images/leading_${index + 1}.png')),
                  const SizedBox(height: 32),
                  Text(captions[index], style: Theme.of(context).textTheme.titleLarge),
                ]),
              ),
            ),
          ),
          FilledButton(
            onPressed: () {
              if (last) {
                Get.toNamed(AppRoutes.HomePages);
              } else {
                controller.nextPage(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                );
              }
            },
            child: Text(last ? '立即进入' : '下一页'),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            for (var i = 0; i < captions.length; i++)
              IconButton(
                tooltip: '第 ${i + 1} 页',
                onPressed: () => controller.jumpToPage(i),
                icon: Icon(i == current ? Icons.circle : Icons.circle_outlined, size: 10),
              ),
          ]),
        ]),
      ),
    );
  }
}
