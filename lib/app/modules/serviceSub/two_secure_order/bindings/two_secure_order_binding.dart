import 'package:get/get.dart';

import '../controllers/two_secure_order_controller.dart';

class TwoSecureOrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TwoSecureOrderController>(
      () => TwoSecureOrderController(),
    );
  }
}
