import 'package:get/get.dart';

import '../controllers/digital_services_controller.dart';

class DigitalServicesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DigitalServicesController>(
      () => DigitalServicesController(),
    );
  }
}
