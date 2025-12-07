import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../../data/repository/user_repository.dart';
import 'user_view_controller.dart';

class UsersBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Dio>(() => Dio(), tag: 'usersDio');

    Get.lazyPut<UsersRepository>(
      () => UsersRepository(Get.find<Dio>(tag: 'usersDio')),
    );

    Get.lazyPut<UsersController>(
      () => UsersController(usersRepository: Get.find<UsersRepository>()),
    );
  }
}
