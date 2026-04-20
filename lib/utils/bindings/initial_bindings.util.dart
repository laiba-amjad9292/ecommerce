import 'package:get/get.dart';
import 'package:ecommerce/services/user_manager.service.dart';

class InitialBinding implements Bindings {
  @override
  void dependencies() {
    // Get.lazyPut(() => UserManager(), fenix: true);

    // Get.lazyPut(() => OrderController());
  }
}
