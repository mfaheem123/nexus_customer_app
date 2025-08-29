// ignore_for_file: camel_case_types

import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:nexus_customer_app/View/auth_screens/register_screen.dart';
import 'package:nexus_customer_app/routes/app_routes.dart';

import 'controller/auth_controller.dart';
import 'forgotOTP.dart';
import 'login-screen.dart';

class forgotPassword extends StatelessWidget {
   forgotPassword({super.key});


  final AuthController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery
        .of(context)
        .size
        .width;
    final screenHeight = MediaQuery
        .of(context)
        .size
        .height;
    return Scaffold(
        body: Container(
            height: screenHeight,
            width: screenWidth,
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 60.0),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: (){
                              Get.toNamed(AppRoutes.login);

                            },
                            child: Icon(Icons.arrow_back,
                              color: Colors.white,
                            ),
                          ),

                        ],
                      ),
                      SizedBox(height: screenHeight/10,),
                      Center(
                        child: const Text(
                          "Forgot Password",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: screenHeight/5,),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: TextField(
                          controller: controller.forgetEmail,
                          decoration: InputDecoration(
                              hintText: "Enter Email",
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18),
                                  borderSide: BorderSide.none
                              ),
                              fillColor: Colors.white.withOpacity(0.3),
                              filled: true,
                              prefixIcon: const Icon(Icons.email)),
                        ),
                      ),
                      SizedBox(height: screenHeight/35,),
                      GestureDetector(
                        onTap: (){
                          controller.submitEmail();
                        },
                        child: Container(
                          height: screenHeight/14,
                          width: screenWidth/1.5,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Color.fromARGB(255, 106, 24, 130)
                          ),
                          child: Center(
                            child: Text("Submit",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 19
                              ),

                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Have an account? ",
                            style: TextStyle(
                                fontSize: 15
                            ),),
                          TextButton(
                              onPressed: () {
                               Get.toNamed(AppRoutes.register);
                              },
                              child: const Text("Sign Up", style: TextStyle(

                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15),)
                          )
                        ],
                      )

                    ],

                  )
              ),
            )
        )
    );
  }
}
