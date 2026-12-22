import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'router/AppPages.dart';
import 'router/AppRoutes.dart';

/// Standalone UI gallery. Only local pages are registered here.
void main() {
  const screens = {
    AppRoutes.LeadingPages,
    AppRoutes.HomePages,
    AppRoutes.FunctionPages,
    AppRoutes.ReleasePages,
    AppRoutes.CommunicationPages,
    AppRoutes.AdminPages,
  };
  runApp(GetMaterialApp(
    title: '校园汇 · 离线预览',
    debugShowCheckedModeBanner: false,
    initialRoute: AppRoutes.LeadingPages,
    getPages: [
      for (final route in AppPages.routes)
        if (screens.contains(route.name))
          GetPage(name: route.name, page: route.page),
    ],
  ));
}
