import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/models/users/user_model.dart';
import 'package:problem_solving_dashboard/services/local_storage_service.dart';
import 'package:problem_solving_dashboard/services/user_api_service.dart';

class GetUserByUsernameViewModel extends ChangeNotifier {
  UserApiService userApiService;
  UserModel? user;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  GetUserByUsernameViewModel({required this.userApiService});

  Future<void> getUserByUsername (String username) async {
    try {
      _error = null;
      _isLoading = true;
      notifyListeners();

      user = await userApiService.getUserByUsername(username);
    } on DioException catch (e) {
      _error = e.response?.data.toString() ?? e.toString();
    }
    catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }

    return Future.value();
  }


}