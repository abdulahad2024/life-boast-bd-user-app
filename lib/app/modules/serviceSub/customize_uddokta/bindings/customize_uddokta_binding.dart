import 'package:get/get.dart';

import '../controllers/customize_uddokta_controller.dart';

class CustomizeUddoktaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomizeUddoktaController>(
      () => CustomizeUddoktaController(),
    );
  }
}
