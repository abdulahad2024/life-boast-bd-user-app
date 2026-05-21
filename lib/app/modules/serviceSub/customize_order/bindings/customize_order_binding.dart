import 'package:get/get.dart';

import '../controllers/customize_order_controller.dart';

class CustomizeOrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomizeOrderController>(
      () => CustomizeOrderController(),
    );
  }
}
