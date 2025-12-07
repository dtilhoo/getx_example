import 'package:get/get.dart';

import '../../data/model/user_model.dart';
import '../../data/repository/user_repository.dart';

class UsersController extends GetxController with StateMixin<List<UserModel>> {
  final UsersRepository usersRepository;

  UsersController({required this.usersRepository});

  // Pagination params
  int _currentPage = 1;
  int _totalPages = 1;

  // Local list of users
  final RxList<UserModel> users = <UserModel>[].obs;

  // Loading flags
  final RxBool isLoadingMore = false.obs;
  final RxBool hasMore = true.obs;

  final int pageSize = 6; // ReqRes default

  @override
  void onInit() {
    super.onInit();
    fetchFirstPage();
  }

  Future<void> fetchFirstPage() async {
    change(null, status: RxStatus.loading());

    _currentPage = 1;
    users.clear();
    hasMore.value = true;

    try {
      final paginated = await usersRepository.fetchUsers(page: _currentPage);
      users.addAll(paginated.data);
      _totalPages = paginated.totalPages;
      hasMore.value = _currentPage < _totalPages;

      change(users, status: RxStatus.success());
    } catch (e) {
      change(null, status: RxStatus.error('Error loading users'));
    }
  }

  Future<void> loadMore() async {
    if (isLoadingMore.value || !hasMore.value) return;

    isLoadingMore.value = true;

    try {
      _currentPage += 1;

      final paginated = await usersRepository.fetchUsers(page: _currentPage);
      users.addAll(paginated.data);
      hasMore.value = _currentPage < _totalPages;

      // update state for obx
      change(users, status: RxStatus.success());
    } catch (e) {
      _currentPage -= 1;
      // keep existing list but maybe show a snackbar
    } finally {
      isLoadingMore.value = false;
    }
  }
}
