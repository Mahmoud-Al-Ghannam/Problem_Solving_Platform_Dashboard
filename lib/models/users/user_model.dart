import '../../enums.dart';

class UserModel {
  late final int userID;
  late final String username;
  late final String? image;
  late final UserRoles role;
  late final DateTime createdAt;
  late final bool isActive;

  UserModel({
    required this.userID,
    required this.username,
    this.image,
    required this.role,
    required this.createdAt,
    required this.isActive,
  });

  UserModel.fromJson(Map<String, dynamic> json) {
    userID = json["userID"];
    username = json["username"];
    image = json["imagePath"];
    role =
        (json["role"].toString() == "System"
            ? UserRoles.System
            : UserRoles.User);
    createdAt = DateTime.parse(json["createdAt"]);
    isActive = json["isActive"];
  }

  @override
  String toString() {
    return 'UserModel{userID: $userID, username: $username, role: $role, createdAt: $createdAt, isActive: $isActive}';
  }

  UserModel copyWith({
    int? userID,
    String? username,
    String? image,
    bool clearImage = false,
    UserRoles? role,
    DateTime? createdAt,
    bool? isActive,
  }) {
    return UserModel(
      userID: (userID ?? this.userID),
      username: (username ?? this.username),
      image: (clearImage ? null : image ?? this.image),
      role: (role ?? this.role),
      createdAt: (createdAt ?? this.createdAt),
      isActive: (isActive ?? this.isActive),
    );
  }
}
