import 'package:flutter/material.dart';

class ReleasePage extends StatefulWidget {
  const ReleasePage({super.key});

  @override
  State<ReleasePage> createState() => _ReleasePageState();
}

class _ReleasePageState extends State<ReleasePage> {
  String category = '动态';
  String visibility = '公开';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('发布'),
        actions: const [
          TextButton(onPressed: null, child: Text('存为草稿')),
          TextButton(onPressed: null, child: Text('确认发布')),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const TextField(
              minLines: 6,
              maxLines: 15,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: '请输入内容…',
              ),
            ),
            const ListTile(
              enabled: false,
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.add_photo_alternate_outlined),
              title: Text('图片/视频'),
            ),
            Wrap(spacing: 8, children: [
              for (final value in ['动态', '吐槽'])
                ChoiceChip(
                  label: Text(value),
                  selected: category == value,
                  onSelected: (_) => setState(() => category = value),
                ),
            ]),
            Wrap(spacing: 8, children: [
              for (final value in ['公开', '匿名'])
                ChoiceChip(
                  label: Text(value),
                  selected: visibility == value,
                  onSelected: (_) => setState(() => visibility = value),
                ),
            ]),
            const SizedBox(height: 16),
            const Text('预览模式下，离开页面后内容不会保存。'),
          ],
        ),
      ),
    );
  }
}
