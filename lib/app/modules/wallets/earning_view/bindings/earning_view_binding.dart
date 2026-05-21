import 'package:get/get.dart';

import '../controllers/earning_view_controller.dart';

class EarningViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EarningViewController>(
      () => EarningViewController(),
    );
  }
}
