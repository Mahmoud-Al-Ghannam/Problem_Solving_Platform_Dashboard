import 'dart:io';

import 'package:dio/dio.dart';
import 'package:problem_solving_dashboard/models/auth/login_response_model.dart';
import 'package:problem_solving_dashboard/models/page_model.dart';
import 'package:problem_solving_dashboard/models/users/user_model.dart';

class _Endpoints {
  String login = "api/v1/auth/login?role=system";
  String updateUser = "api/v1/users";
  String changePassword = "api/v1/auth/change-password";

  String getUserByID(int userID) => "api/v1/users/id/$userID";
  String getUserByUsername(String username) => "api/v1/users/username/$username";

  String getAllUsers({
    required int page,
    required int limit,
    String? username,
    bool? isActive,
  }) {
    String endpoint = "api/v1/users/dashboard?page=$page&limit=$limit";
    if (username != null && username.isNotEmpty) {
      endpoint += "&username=$username";
    }
    if (isActive != null) {
      endpoint += "&isActive=$isActive";
    }
    return endpoint;
  }

  String updateUserActivation(int userID, bool activation) =>
      "api/v1/users/activation?userID=$userID&isActive=$activation";
}

class UserApiService {
  final endpoints = _Endpoints();

  Dio dio;
  UserApiService({required this.dio});


  Future<LoginResponseModel> login(String username, String password) async {


    final response = await dio.post(
      endpoints.login,
      data: {"username": username, "password": password},
    );
    Map<String,dynamic> json = response.data;
    
    return LoginResponseModel.fromJson(json);
  }

  Future<void> updateUser (File? image) async {

    FormData formData;
    if (image == null) {
      formData = FormData.fromMap({
        "profileImage" : null
      });
    } else {
      String fileName = image.path.split('/').last;
      formData = FormData.fromMap({
        "profileImage" : await MultipartFile.fromFile(image.path,filename: fileName)
      });
    }

    await dio.put(endpoints.updateUser,data: formData);
  }

  Future<void> changePassword(String oldPassword,String newPassword) async {
    Map<String,dynamic> data = {
      "oldPassword" : oldPassword,
      "newPassword" : newPassword,
    };
    await dio.put(endpoints.changePassword,data: data);
  }

  Future<UserModel> getUserByID(int userID) async {
    final response = await dio.get(endpoints.getUserByID(userID));
    Map<String, dynamic> data = response.data;

    return UserModel.fromJson(data);
  }

  Future<UserModel> getUserByUsername(String username) async {
    final response = await dio.get(endpoints.getUserByUsername(username));
    Map<String, dynamic> data = response.data;

    return UserModel.fromJson(data);
  }

  Future<PageModel<UserModel>> getAllUsers({
    required int page,
    required int limit,
    String? username,
    bool? isActive,
  }) async {

    List<UserModel> users = [];
    final response = await dio.get(
      endpoints.getAllUsers(
        page: page,
        limit: limit,
        username: username,
        isActive: isActive,
      ),
    );
    List<dynamic> data = response.data["items"];

    for (var item in data) {
      Map<String, dynamic> itemData = item;
      users.add(UserModel.fromJson(itemData));
    }

    PageModel<UserModel> usersPage = PageModel(items: users,
        totalItems: response.data["totalItems"],
        totalPages: response.data["totalPages"],
        currentPage: response.data["currentPage"],
        hasMore: response.data["hasMore"]);

    return usersPage;
  }

  Future<void> updateUserActivation(int userID, bool activation) async {
    await dio.put(endpoints.updateUserActivation(userID,activation));
  }
}
