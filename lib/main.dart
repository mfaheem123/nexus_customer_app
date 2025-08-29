import 'package:flutter/material.dart';

import 'package:device_preview/device_preview.dart';
import 'package:get/get.dart';
import 'package:nexus_customer_app/routes/app_pages.dart';
import 'package:nexus_customer_app/routes/app_routes.dart';

import 'View/auth_screens/splash_screen.dart';
import 'View/where_to_go/destination/destination.dart';
import 'View/where_to_go/osm_map.dart';

void main() => runApp(
  DevicePreview(
    enabled: false,
    builder: (context) => MyApp(), // Wrap your app
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Nexus App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: AppRoutes.destinationScreen,
     getPages: AppPages.pages,
      debugShowCheckedModeBanner: false,
    );
  }
}


