import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart' ;
import 'package:nexus_customer_app/View/auth_screens/forgotOTP.dart';
import 'package:nexus_customer_app/routes/app_routes.dart';
import 'package:dio/dio.dart'as dio;

class AuthController extends GetxController {
  // Walkthrough screen
  final PageController pageController = PageController(initialPage: 0);
  var currentPage = 0.obs;

  void onPageChanged(int index) => currentPage.value = index;

  void nextPage() {
    if (pageController.hasClients) {
      pageController.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.ease);
    }
  }

  // Welcome screen
  var loginTextColor = Colors.white.obs;
  var registerTextColor = Colors.white.obs;

  void onLoginTap() => loginTextColor.value = Colors.lime;

  void onRegisterTap() => registerTextColor.value = Colors.lime;

  // --- Login Section ---
  final emailLoginController = TextEditingController();
  final passwordLoginController = TextEditingController();
  var isLoginPasswordVisible = false.obs;
  var isLoginLoading = false.obs;

  void toggleLoginPasswordVisibility() {
    isLoginPasswordVisible.value = !isLoginPasswordVisible.value;
  }

  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  void login() {
    final email = emailLoginController.text.trim();
    final password = passwordLoginController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Fluttertoast.showToast(
        msg: "Enter complete details of user.",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    if (!isValidEmail(email)) {
      Fluttertoast.showToast(
        msg: "Please enter a valid email address.",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }
   
    loginUser();
  }
  Future<void> loginUser()async{
    isLoginLoading.value = true;
    try{
      final formData = dio.FormData.fromMap({
        "customerEmail": emailLoginController.text.trim(),
        "password": passwordLoginController.text.trim(),
      });
      final response = await dioClient.post('http://192.168.110.7:8000/api/customerRegisteration/login', data: formData,);
      if(response.statusCode==200){
        print(response.data.toString());
        Get.offNamed(AppRoutes.map);
      }else {
        print('Response :${response.statusCode}');

      }
    }catch(e){
      print("Error: ${e}");
    }

  }

  // --- Registration Section ---


  final firstname = TextEditingController();
  final lastname = TextEditingController();
  final emailRegisterController = TextEditingController();
  final passwordRegistrationController = TextEditingController();
  final phoneController = TextEditingController();

  var mobile = ''.obs;
  var isChecked = false.obs;
  var isPasswordVisible = false.obs;
  var isLoading = false.obs;
  var responseDate = {}.obs;

  final dioClient = dio.Dio();


  Future<void> registerUser() async {
    isLoading.value = true;
    try {
      final formData = dio.FormData.fromMap({
        "userId": "USR00021",
        "customerName": '${firstname.text.trim()} ${lastname.text.trim()}',
        "emailaddress": emailRegisterController.text.trim(),
        "mobileNumber": phoneController.text.trim(),
        "password": passwordRegistrationController.text.trim(),
      });
      final response = await dioClient.post('http://192.168.110.7:8000/api/customerRegisteration/register', data: formData,);
      if(response.statusCode==200){
        print(response.data.toString());
        setEmail(emailRegisterController.text.trim());
        Get.toNamed(AppRoutes.forgotOtp);

      }
      print(response.statusCode);
    }catch(e){
      print("🚨 Error: $e");
    }
    isLoading.value=false;

  }



  // final Dio _dio = Dio(BaseOptions(
  //   baseUrl: '',
  //   //Base Url here
  //
  // ));

  //  registerUser() async {
  //   isLoading.value = true;
  //   try {
  //     Response response = await _dio.post('http://192.168.110.7:8000/api/customerRegisteration/register',
  //       data:
  //       {
  //         "userId": "USR00011",
  //         "customerName": firstname.text.trim() + lastname.text.trim(),
  //         "emailaddress": emailRegisterController.text.trim(),
  //         "mobileNumber": phoneController.text.trim(),
  //         "password": passwordRegistrationController.text.trim(),
  //       },
  //       options: Options(
  //         headers: {
  //           'Content-Type': 'application/json',
  //         },
  //       ),
  //     );
  //     responseDate.value = response.data;
  //     if (response.statusCode == 200) {
  //       print(response.statusCode);
  //       print(response.data.toString());
  //     }
  //   } catch (e) {
  //     Get.snackbar("Error", e.toString());
  //     print(e.toString());
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }


  bool isValidPassword(String password) {
    String pattern = r'^(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>]).{6,}$';
    return RegExp(pattern).hasMatch(password);
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleCheckbox(bool? value) {
    isChecked.value = value ?? false;
  }

  void onPhoneChanged(String countryCode, String number) {
    if (number.startsWith('0')) number = number.substring(1);
    mobile.value = countryCode + number;
  }

  void register() {


    final email = emailRegisterController.text.trim();
    final password = passwordRegistrationController.text.trim();

    if (firstname.text.isEmpty ||
        lastname.text.isEmpty ||
        emailRegisterController.text.isEmpty ||
        mobile.isEmpty ||
        passwordRegistrationController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: "Enter complete details of user.",
          backgroundColor: Colors.red,
          textColor: Colors.white);
      return;
    }
    if (!isValidEmail(email)) {
      Fluttertoast.showToast(
        msg: "Please enter a valid email address.",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }
    if (!isValidPassword(password)) {
      Fluttertoast.showToast(
          msg: "Password must contain at least 1 uppercase letter, 1 number, and 1 special character.",
          backgroundColor: Colors.red,
          textColor: Colors.white);
      return;
    }
    if (!isChecked.value) {
      Fluttertoast.showToast(
          msg: "Please read and accept Terms and Conditions.",
          backgroundColor: Colors.red,
          textColor: Colors.white);
      return;
    }else{
      isLoading.value = true;

      registerUser();
    }



  }


  // forget Password controller
  final TextEditingController forgetEmail = TextEditingController();

  String get emailText => forgetEmail.text.trim();

  bool isForgetPasswordLoading = false;

  void submitEmail() async {
    // String emailText = forgetEmail.text.trim();

    // Simple email regex
    bool isValidEmail(String email) {
      return RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email);
    }

    if (emailText.isEmpty) {
      Fluttertoast.showToast(
          msg: "Please enter email",
          backgroundColor: Colors.red,
          textColor: Colors.white);

      return;
    }

    if (!isValidEmail(emailText)) {
      Fluttertoast.showToast(
          msg: "Enter a valid email address.",
          backgroundColor: Colors.red,
          textColor: Colors.white);
      return;
    }else{
      forgetPassword();

    }


  }

  Future<void> forgetPassword() async {
    isForgetPasswordLoading = true;
    try {
      final formData = dio.FormData.fromMap({
        "emailaddress":emailText,


      });
      final  response = await dioClient.post('http://192.168.110.7:8000/api/customerRegisteration/forgotPassword', data: formData,);
      if(response.statusCode==200){
        print(response.data.toString());
        setEmail(emailText);
        Get.toNamed(AppRoutes.forgotOtp);

      }
      print(response.statusCode);
    }catch(e){
      print("🚨 Error: $e");
    }
    isLoading.value=false;

  }


  // OtpScreen controller

  Timer? _timer;
  RxInt remainingTimeInSeconds = 900.obs;
  bool isOtpExpired = false;

  bool isOtpLoading = false;
  final List<TextEditingController> otpControllers =
  List.generate(4, (_) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(4, (_) => FocusNode());
  @override
  void onInit() {
    // TODO: implement onInit
    startTimer();
    super.onInit();
  }


  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTimeInSeconds.value > 0) {
          remainingTimeInSeconds.value--;

      } else {
        timer.cancel();
          isOtpExpired = true;
      }
    });
  }
  String formatTime(RxInt seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }
  var email = ''.obs;

  void setEmail(String value) {
    email.value = value.trim();
  }


  Future<void> OTPverify() async {
    String otpCode = otpControllers.map((controller) => controller.text).join();
    isOtpLoading = true;
    try {
      print(email);
      final formData = dio.FormData.fromMap({
        "emailaddress":email,
        "OTP":otpCode,


      });
      final  response = await dioClient.post('http://192.168.110.7:8000/api/customerRegisteration/verify', data: formData,);
      if(response.statusCode==200){
        print(response.data.toString());
        Get.offNamed(AppRoutes.map);
        // ✅ Clear all OTP fields
        for (var controller in otpControllers) {
          controller.clear();
        }

      }
      print(response.statusCode);
    }catch(e){
      print("🚨 Error: $e");
    }
    isLoading.value=false;

  }

// resetPassword controller



  bool isResetPasswordLoading = false;
  bool isConfirmPasswordVisible = false;

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();


  Future<void> resetPassword() async {
    isResetPasswordLoading = true;
    try {
      final formData = dio.FormData.fromMap({
        "emailaddress": email.trim(),
        "password": passwordController.text.trim(),
        "confirmPassword": confirmPasswordController.text.trim(),
      });
      final response = await dioClient.post('http://192.168.110.7:8000/api/customerRegisteration/resetPassword?emailaddress'
        , data: formData,);
      if(response.statusCode==200){
        print(response.data.toString());
        setEmail(emailRegisterController.text.trim());
        Get.toNamed(AppRoutes.map);

      }
      print(response.statusCode);
    }catch(e){
      print("🚨 Error: $e");
    }
    isResetPasswordLoading=false;

  }




}