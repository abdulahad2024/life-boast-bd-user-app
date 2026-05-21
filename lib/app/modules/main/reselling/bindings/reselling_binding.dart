import 'package:get/get.dart';

import '../controllers/reselling_controller.dart';

class ResellingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ResellingController>(
      () => ResellingController(),
    );
  }
}
