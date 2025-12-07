import 'package:get/get.dart';
import 'package:getx_example/view/user/user_view.dart';

import '../../view/user/user_controller_binding.dart';
import '../../view/user_detail/user_detail_controller_binding.dart';
import '../../view/user_detail/user_detail_view.dart';

class UsersRoutes {
  static const users = '/users';
  static const userDetail = '/users/detail';
}

class PortalNav {
  static List<GetPage> routes = [
    GetPage(
      name: UsersRoutes.users,
      page: () => UserView(),
      binding: UsersBindings(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: UsersRoutes.userDetail,
      page: () => const UserDetailView(),
      binding: UserDetailBinding(),
      transition: Transition.rightToLeft,
    ),
  ];
}
