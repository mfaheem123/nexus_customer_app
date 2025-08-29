import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus_customer_app/View/auth_screens/controller/auth_controller.dart';
import 'package:nexus_customer_app/routes/app_routes.dart';
import 'login-screen.dart';
import 'register_screen.dart';

class WelcomeScreen extends StatelessWidget {
   WelcomeScreen({super.key});


  final controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 30, 1, 44),
              Color.fromARGB(255, 227, 194, 242),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const Text(
              "WELCOME TO SEACARS",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const CircleAvatar(
              radius: 90,
              backgroundImage: AssetImage("assets/logo.png"),
            ),
            Column(
              children: [
                GestureDetector(
                  onTap: () {
                    controller.onLoginTap();
                    Get.offNamed(AppRoutes.login);
                  },
                  child: Container(
                    height: screenHeight / 14,
                    width: screenWidth / 1.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(255, 106, 24, 130),
                    ),
                    child: Center(
                      child: Obx(() => Text(
                        "Login",
                        style: TextStyle(
                          color: controller.loginTextColor.value,
                          fontWeight: FontWeight.bold,
                          fontSize: 19,
                        ),
                      )),
                    ),
                  ),
                ),
                SizedBox(height: screenHeight / 45),
                GestureDetector(
                  onTap: () {
                    controller.onRegisterTap();
                    Get.offNamed(AppRoutes.register);
                  },
                  child: Container(
                    height: screenHeight / 14,
                    width: screenWidth / 1.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(255, 106, 24, 130),
                    ),
                    child: Center(
                      child: Obx(() => Text(
                        "Register",
                        style: TextStyle(
                          color: controller.registerTextColor.value,
                          fontWeight: FontWeight.bold,
                          fontSize: 19,
                        ),
                      )),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
