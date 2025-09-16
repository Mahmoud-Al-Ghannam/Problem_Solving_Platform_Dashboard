import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/helper_methods.dart';
import '../../services/user_api_service.dart';

class ChangePasswordState {
  final bool isLoading;
  final String? error;
  final String oldPassword;
  final String newPassword;

  ChangePasswordState({
    this.oldPassword = "",
    this.newPassword = "",
    this.isLoading = false,
    this.error,
  });

  ChangePasswordState copyWith({
    bool? isLoading,
    String? oldPassword,
    String? newPassword,
    String? error,
    bool clearError = false,
  }) {
    return ChangePasswordState(
        error: (clearError ? null : error ?? this.error),
        isLoading: isLoading ?? this.isLoading,
        oldPassword: oldPassword ?? this.oldPassword,
        newPassword: newPassword ?? this.newPassword);
  }
}

class ChangePasswordViewModel extends ChangeNotifier {
  UserApiService userApiService;
  ChangePasswordState _state = ChangePasswordState();

  ChangePasswordState get state => _state;

  ChangePasswordViewModel({required this.userApiService});

  Future<void> changePassword(String oldPassword, String newPassword) async {
    try {
      _state = _state.copyWith(
          isLoading: true,
          clearError: true,
          oldPassword: oldPassword,
          newPassword: newPassword);
      notifyListeners();

      await userApiService.changePassword(oldPassword, newPassword);
    } on DioException catch (e) {
      _state = _state.copyWith(
          error: 'Failed Change Password:\n${getErrorFromDioException(e)}');
    } catch (e) {
      _state =
          _state.copyWith(error: 'Failed Change Password:\n${e.toString()}');
    } finally {
      _state = _state.copyWith(isLoading: false);
      notifyListeners();
    }

    return Future.value();
  }

  void resetError() {
    _state = _state.copyWith(clearError: true, isLoading: false);
    notifyListeners();
  }

  void changeState({
    String? oldPassword,
    String? newPassword,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    _state = _state.copyWith(
        oldPassword: oldPassword,
        newPassword: newPassword,
        clearError: clearError,
        isLoading: isLoading,
        error: error);

    notifyListeners();
  }
}
