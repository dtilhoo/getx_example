import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/navigation/navigator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter GetX app',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),

      initialRoute: UsersRoutes.users,
      getPages: PortalNav.routes,
    );
  }
}
