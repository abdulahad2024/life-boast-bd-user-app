import 'package:get/get.dart';

import '../controllers/two_uddokta_controller.dart';

class TwoUddoktaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TwoUddoktaController>(
      () => TwoUddoktaController(),
    );
  }
}
