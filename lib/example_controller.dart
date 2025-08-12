import 'package:get/get.dart';

class ExampleController extends GetxController {
  RxBool notifications = false.obs;
  setNotifications(bool value) {
    notifications.value = value;
  }
}
