import 'package:get/get.dart';
import 'package:nexus_customer_app/View/auth_screens/controller/auth_controller.dart';
import 'package:nexus_customer_app/View/where_to_go/destination/controller/destination_controller.dart';

class DestinationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DestinationController>(() => DestinationController());
  }
}
