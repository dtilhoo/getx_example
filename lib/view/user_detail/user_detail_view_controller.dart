import 'package:get/get.dart';

import '../../data/model/user_model.dart';

class UserDetailController extends GetxController {
  late final UserModel user;

  @override
  void onInit() {
    super.onInit();

    user = Get.arguments as UserModel;
  }
}
