import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:nexus_customer_app/View/auth_screens/controller/auth_controller.dart';
import 'package:nexus_customer_app/routes/app_routes.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});


  final AuthController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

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
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: screenHeight / 10),
              const Text(
                "Sign up",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                "Create your account",
                style: TextStyle(fontSize: 15, color: Colors.white),
              ),
              const SizedBox(height: 30),

              // First Name
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: controller.firstname,
                  decoration: inputDecoration("First Name", Icons.person),
                ),
              ),
              const SizedBox(height: 15),

              // Last Name
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: controller.lastname,
                  decoration: inputDecoration("Last Name", Icons.person),
                ),
              ),
              const SizedBox(height: 15),

              // Email
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: controller.emailRegisterController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: inputDecoration("Email", Icons.email),
                ),
              ),
              const SizedBox(height: 15),

              // Phone
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: IntlPhoneField(
                  controller: controller.phoneController,
                  decoration: inputDecoration("Phone Number", Icons.phone),
                  initialCountryCode: 'GB',
                  onChanged: (phone) {
                    controller.onPhoneChanged(phone.countryCode, phone.number);
                  },
                ),
              ),
              const SizedBox(height: 15),

              // Password
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Obx(() => TextField(
                  controller: controller.passwordRegistrationController,
                  obscureText: !controller.isPasswordVisible.value,
                  keyboardType: TextInputType.visiblePassword,
                  decoration: inputDecoration("Enter Password", Icons.lock)
                      .copyWith(
                    suffixIcon: GestureDetector(
                      onTap: controller.togglePasswordVisibility,
                      child: Icon(
                        controller.isPasswordVisible.value
                            ? Icons.remove_red_eye
                            : Icons.visibility_off,
                      ),
                    ),
                  ),
                )),
              ),
              const SizedBox(height: 15),

              // Terms Checkbox
              Obx(() => Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Checkbox(
                    value: controller.isChecked.value,
                    onChanged: controller.toggleCheckbox,
                    activeColor: Colors.blue,
                  ),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        style: TextStyle(
                            color: Colors.grey[800], fontSize: 12),
                        children: [
                          const TextSpan(
                              text:
                              'By creating an account, I accept the '),
                          TextSpan(
                            text: 'Terms and Conditions',
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.toNamed(AppRoutes.termAndConditions);
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )),

              const SizedBox(height: 30),

              // Sign Up Button
              Obx(() => ElevatedButton(
                onPressed: controller.register,
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: const Color.fromARGB(255, 106, 24, 130),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 150, vertical: 22),
                  textStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 19),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: controller.isLoading.value
                    ? const CircularProgressIndicator(
                  color: Colors.white,
                )
                    : const Text('Sign Up'),
              )),

              // Login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account?",
                      style: TextStyle(fontSize: 15)),
                  TextButton(
                    onPressed: () {
                      Get.offNamed(AppRoutes.login);
                    },
                    child: const Text("Login",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      fillColor: Colors.white.withOpacity(0.3),
      filled: true,
      prefixIcon: Icon(icon),
    );
  }
}
