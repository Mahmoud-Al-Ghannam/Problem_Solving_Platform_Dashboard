import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/helper_methods.dart';
import 'package:problem_solving_dashboard/models/auth/login_response_model.dart';
import 'package:problem_solving_dashboard/services/local_storage_service.dart';
import 'package:problem_solving_dashboard/services/user_api_service.dart';

class LoginViewModel extends ChangeNotifier {
  UserApiService userApiService;

  LoginResponseModel? _loginResponseModel;
  LoginResponseModel? get loginResponseModel => _loginResponseModel;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  LoginViewModel({required this.userApiService});

  Future<void> login (String username,String password) async {
    try {
      _error = null;
      _isLoading = true;
      notifyListeners();

      _loginResponseModel = await userApiService.login(username, password);

    } on DioException catch (e) {
      _error = getErrorFromDioException(e);
      int x = 10;
    }
    catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }

    return Future.value();
  }

  void resetError () {
    _error = null;
    _isLoading = false;
    notifyListeners();
  }

}