import 'package:get/get.dart';

import '../controllers/earning_history_controller.dart';

class EarningHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EarningHistoryController>(
      () => EarningHistoryController(),
    );
  }
}
