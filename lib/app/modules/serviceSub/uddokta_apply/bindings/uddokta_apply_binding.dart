import 'package:get/get.dart';

import '../controllers/uddokta_apply_controller.dart';

class UddoktaApplyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UddoktaApplyController>(
      () => UddoktaApplyController(),
    );
  }
}
