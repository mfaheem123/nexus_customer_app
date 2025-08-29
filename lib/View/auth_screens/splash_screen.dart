import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus_customer_app/routes/app_routes.dart';
import 'controller/auth_controller.dart';



class SplashScreen extends StatefulWidget {
   SplashScreen({super.key});

  final controller = Get.find<AuthController>();


  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Navigate after 3 seconds
    Future.delayed(const Duration(seconds: 100), () {
     Get.toNamed(AppRoutes.walkThrought);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF262C60),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            width: MediaQuery.of(context).size.width * 0.9,
            height: MediaQuery.of(context).size.height * 0.28,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/logo.png'))),

          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.01),

        ],
      ),
    );
  }
}
