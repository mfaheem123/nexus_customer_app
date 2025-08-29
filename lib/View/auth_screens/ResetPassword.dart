// ignore_for_file: must_be_immutable, prefer_typing_uninitialized_variables

import 'dart:convert';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:nexus_customer_app/View/auth_screens/controller/auth_controller.dart';

import 'login-screen.dart';
class ResetPasswordScreen extends StatefulWidget {
  var email;
   ResetPasswordScreen({super.key,
  required this.email
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}










class _ResetPasswordScreenState extends State<ResetPasswordScreen> {


  // Resetpassword() async {
  //
  //
  //   if (mounted) {
  //     setState(() {
  //       isLoading = true;
  //     });
  //   }
  //   var url =
  //       'https://nexustechnologys.com:4000/api/customerRegisteration/resetPassword';
  //
  //
  //   Map<String, dynamic> data = {
  //     "emailaddress": widget.email,
  //     "password": _passwordController.text,
  //     "confirmPassword": _confirmpasswordController.text,
  //     // "_id": widget.id,
  //   };
  //
  //   try {
  //     var response = await http.post(Uri.parse(url),
  //         headers: {'Content-Type': 'application/json'},
  //         body: jsonEncode(data));
  //     var jsonData = json.decode(response.body);
  //     print("JSON Data::::::::::::: $jsonData");
  //     if (response.statusCode == 200) {
  //       Navigator.pushReplacement(
  //           context, MaterialPageRoute(builder: (context) =>  LoginScreen()));
  //     } else {
  //       // handle error
  //     }
  //   } catch (e) {
  //     // error dialog (same as your existing one)
  //   } finally {
  //     if (mounted) {
  //       setState(() {
  //         isLoading = false;
  //       });
  //     }
  //   }
  // }




final AuthController controller= Get.find();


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

                      SizedBox(height: screenHeight/5,),
                      Center(
                        child: const Text(
                          "Reset Password",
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
                          controller: controller.passwordController,
                          obscureText: !controller.isPasswordVisible.value,
                          decoration: InputDecoration(
                              suffixIcon: GestureDetector(

                                  onTap: controller.togglePasswordVisibility,
                                  child: Icon(controller.isPasswordVisible.value ?Icons.remove_red_eye:Icons.visibility_off)),
                              hintText: "Enter Password",
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18),
                                  borderSide: BorderSide.none
                              ),
                              fillColor: Colors.white.withOpacity(0.3),
                              filled: true,
                              prefixIcon: const Icon(Icons.lock)),
                        ),
                      ),
                      SizedBox(height: screenHeight/45,),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: TextField(
                          controller: controller.confirmPasswordController,
                          obscureText: !controller.isPasswordVisible.value,
                          decoration: InputDecoration(
                              suffixIcon: GestureDetector(

                                  onTap: controller.togglePasswordVisibility,
                                  child: Icon(controller.isConfirmPasswordVisible ?Icons.remove_red_eye:Icons.visibility_off)),
                              hintText: "Enter Confirm Password",
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18),
                                  borderSide: BorderSide.none
                              ),
                              fillColor: Colors.white.withOpacity(0.3),
                              filled: true,
                              prefixIcon: const Icon(Icons.lock)),
                        ),
                      ),
                      SizedBox(height: screenHeight/35,),
                      GestureDetector(
                        onTap: () {
                          String password =controller.passwordController.text.trim();
                          String confirmPassword = controller.confirmPasswordController.text.trim();

                          // Check empty fields
                          if (password.isEmpty || confirmPassword.isEmpty) {
                            ScaffoldMessenger.of(context).removeCurrentSnackBar();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please fill all fields."),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          // Check password format
                          if (!controller.isValidPassword(password)) {
                            ScaffoldMessenger.of(context).removeCurrentSnackBar();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Password must be at least 8 characters,\ninclude uppercase, lowercase, number, and special character."),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          // Check if passwords match
                          if (password != confirmPassword) {
                            ScaffoldMessenger.of(context).removeCurrentSnackBar();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Passwords do not match."),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          // All checks passed, call API
                          controller.resetPassword();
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


                    ],

                  )
              ),
            )
        )
    );
  }
}