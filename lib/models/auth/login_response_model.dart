class LoginResponseModel {
  final String token, username;
  final int userID;

  LoginResponseModel({
    required this.token,
    required this.username,
    required this.userID,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      token: json["token"],
      username: json["userName"],
      userID: json["userId"],
    );
  }
}
