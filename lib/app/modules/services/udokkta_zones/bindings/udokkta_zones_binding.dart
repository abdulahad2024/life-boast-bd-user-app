import 'package:get/get.dart';

import '../controllers/udokkta_zones_controller.dart';

class UdokktaZonesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UdokktaZonesController>(
      () => UdokktaZonesController(),
    );
  }
}
