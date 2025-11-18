import 'package:get/get.dart';

import '../controllers/set_url_port_controller.dart';

class SetUrlPortBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SetUrlPortController());
  }
}
