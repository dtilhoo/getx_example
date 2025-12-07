class UserModel {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String avatar;

  UserModel({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.avatar,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'].toString(),
      email: json['email'] ?? '',
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      avatar: json['avatar'] ?? '',
    );
  }
}

class PaginatedUsers {
  final List<UserModel> data;
  final int page;
  final int totalPages;

  PaginatedUsers({
    required this.data,
    required this.page,
    required this.totalPages,
  });

  factory PaginatedUsers.fromJson(Map<String, dynamic> json) {
    final list = (json['data'] as List<dynamic>? ?? [])
        .map((e) => UserModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return PaginatedUsers(
      data: list,
      page: json['page'] ?? 1,
      totalPages: json['total_pages'] ?? 1,
    );
  }
}
