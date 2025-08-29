// ignore_for_file: must_be_immutable, prefer_typing_uninitialized_variables

import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:nexus_customer_app/View/auth_screens/welcome_screen.dart';
import 'login-screen.dart';

class EmailVerificationScreen extends StatefulWidget {
   var id;
   var email;

   EmailVerificationScreen({
    super.key,
    required this.id,
    required this.email
  });

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  Timer? _timer;
  int _remainingTimeInSeconds = 900;
  bool canResend = false;

  bool isLoading = false;
  final List<TextEditingController> otpControllers =
  List.generate(4, (_) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(4, (_) => FocusNode());
  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  registeration() async {
    String otpCode = otpControllers.map((controller) => controller.text).join();

    // Check if any OTP field is empty
    if (otpControllers.any((controller) => controller.text.trim().isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter all fields")),
      );
      return; // stop further execution
    }

    if (mounted) {
      setState(() {
        isLoading = true;
      });
    }
    var url =
        'https://nexustechnologys.com:4000/api/customerRegisteration/verify';


    Map<String, dynamic> data = {
      "OTP": otpCode,
      "emailaddress": widget.email,
    };

    try {
      var response = await http.post(Uri.parse(url),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(data));
      var jsonData = json.decode(response.body);
      print("JSON Data::::::::::::: $jsonData");
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("OTP has been Confirmed"),
          backgroundColor: Colors.green,
          ),
        );

        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) =>  LoginScreen()));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("OTP has not been confirmed"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Bad Request"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }




  void startTimer() {
    setState(() {
      _remainingTimeInSeconds = 900;
      canResend = false;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTimeInSeconds > 0) {
        setState(() {
          _remainingTimeInSeconds--;
        });
      } else {
        timer.cancel();
        setState(() {
          canResend = true;
        });
      }
    });
  }

  resendOtp() async {
    String otpCode = otpControllers.map((controller) => controller.text).join();
    print("Collected OTP: $otpCode");

    if (mounted) {
      setState(() {
        isLoading = true;
      });
    }
    var url =
        'https://nexustechnologys.com:4000/api/customerRegisteration/resendOTP';


    Map<String, dynamic> data = {

      "emailaddress": widget.email,
      // "_id": widget.id,
    };

    try {
      var response = await http.post(Uri.parse(url),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(data));
      var jsonData = json.decode(response.body);
      print("JSON Data::::::::::::: $jsonData");
      if (response.statusCode == 200) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("The OTP has been resent to your email"),
            backgroundColor: Colors.green,

            ),
          );
          // ✅ Reset timer and show Confirm button again
          if (mounted) {
            setState(() {
              canResend = false; // Hide Resend button
              _remainingTimeInSeconds = 200;
            });
          }
          startTimer(); // Restart timer
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("OTP has been  Not sent to your email"),
            backgroundColor: Colors.red
          ),
        );
        // handle error
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Bad Request"),
            backgroundColor: Colors.red

        ),
      );
      // error dialog (same as your existing one)
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }



  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }

  @override
  Widget build(BuildContext context) {
    // print(widget.emailAddress);
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 30, 1, 44),
          leading: GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>  WelcomeScreen()));
              },
              child: Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child:
                      Icon(Icons.arrow_back, color: Colors.white, size: 40)))),
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [
            Color.fromARGB(255, 30, 1, 44),
            Color.fromARGB(255, 227, 194, 242),
          ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
          child: SafeArea(
            child: Stack(
              children: [
                // Back Arrow
                // Positioned(
                //     top: 20,
                //     left: 16,
                //     child: IconButton(
                //         icon: const Icon(Icons.arrow_back,
                //             color: Colors.white, size: 40),
                //         onPressed: () {
                //           Navigator.pushReplacement(
                //               context,
                //               MaterialPageRoute(
                //                   builder: (context) => const RegisterScreen()));
                //         })),
                // Center Content with upward adjustment
                Transform.translate(
                  offset: const Offset(0, -90), // Move upward by 50 pixels
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 30), // Adjust spacing
                          // Heading
                          const Text("Email Verification",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 40), // Reduced spacing
                          // Verification Message
                          const Text(
                              "We have sent you a verification code on your email address",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 25)),
                          const SizedBox(height: 20), // Reduced spacing
                          // Email Address
                          Text(widget.email,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 25,
                                  fontWeight: FontWeight.w500)),
                          const SizedBox(height: 40), // Reduced spacing
                          // Code Input Boxes
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(4, (index) {
                              return SizedBox(
                                width: 60,
                                height: 60,
                                child: TextField(
                                  controller: otpControllers[index],
                                  focusNode: focusNodes[index],
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  maxLength: 1,
                                  style: const TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                  decoration: InputDecoration(
                                    counterText: "",
                                    filled: true,
                                    fillColor: Colors.transparent,
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(color: Colors.black, width: 2),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(color: Colors.white, width: 2),
                                    ),
                                  ),
                                  onChanged: (value) {
                                    if (value.length == 1) {
                                      if (index + 1 < otpControllers.length) {
                                        FocusScope.of(context).requestFocus(focusNodes[index + 1]);
                                      } else {
                                        FocusScope.of(context).unfocus(); // All fields filled
                                      }
                                    } else if (value.isEmpty && index > 0) {
                                      FocusScope.of(context).requestFocus(focusNodes[index - 1]);
                                    }
                                  },
                                ),
                              );
                            }),
                          ),


                          const SizedBox(height: 25), // Reduced spacing
                          // Divider
                          const Divider(
                            color: Colors.white,
                            thickness: 2,
                          ),
                          const SizedBox(height: 30),
                          // Resend Timer Text
                          Text(
                              "Resend code after ${formatTime(_remainingTimeInSeconds)}",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey[800],
                                  fontSize: 24)),
                          const SizedBox(height: 40), // Reduced spacing
                          // Confirm Button
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: canResend
                                ? ElevatedButton(
                              onPressed: resendOtp,
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.white,
                                backgroundColor: Colors.red,
                                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 22),
                                textStyle: const TextStyle(fontSize: 28),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: const Text('Resend OTP'),
                            )
                                : ElevatedButton(
                              onPressed: () {
                                registeration();
                              },
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.white,
                                backgroundColor: const Color.fromARGB(255, 106, 24, 130),
                                padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 22),
                                textStyle: const TextStyle(fontSize: 28),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: const Text('Confirm'),
                            ),
                          )

                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
