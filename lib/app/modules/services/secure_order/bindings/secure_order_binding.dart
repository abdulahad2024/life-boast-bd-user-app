import 'package:get/get.dart';

import '../controllers/secure_order_controller.dart';

class SecureOrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SecureOrderController>(
      () => SecureOrderController(),
    );
  }
}
