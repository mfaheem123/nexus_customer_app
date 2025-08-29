import 'package:get/get.dart';
import 'package:nexus_customer_app/View/auth_screens/controller/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
