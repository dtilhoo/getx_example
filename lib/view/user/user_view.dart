import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/navigation/navigator.dart';
import 'user_view_controller.dart';

class UserView extends GetView<UsersController> {
  UserView({super.key});

  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    _scrollController.addListener(_onScroll);

    return Scaffold(
      appBar: AppBar(title: const Text('Users (GetX + pagination)')),
      body: controller.obx(
        (state) {
          final users = state ?? [];

          if (users.isEmpty) {
            return const Center(child: Text('No users found'));
          }

          return Obx(
            () => ListView.separated(
              controller: _scrollController,
              itemCount: users.length + (controller.hasMore.value ? 1 : 0),
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                if (index >= users.length) {
                  // Loader at bottom
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final user = users[index];
                return ListTile(
                  minTileHeight: 100,
                  onTap: () {
                    Get.toNamed(
                      UsersRoutes.userDetail,
                      arguments: user, // <- pass full UserModel
                    );
                  },
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(user.avatar),
                  ),
                  title: Text('${user.firstName} ${user.lastName}'),
                  subtitle: Text(user.email),
                );
              },
            ),
          );
        },
        onLoading: const Center(child: CircularProgressIndicator()),
        onError: (err) => Center(child: Text(err ?? 'Error')),
      ),
    );
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;

    if (currentScroll >= (maxScroll - 100)) {
      controller.loadMore();
    }
  }
}
