import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import '../../services/user_api_service.dart';

class UpdateUserActivationState {
  final bool isLoading;
  final String? error;

  UpdateUserActivationState({
    this.isLoading = false,
    this.error,
  });

  UpdateUserActivationState copyWith({
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return UpdateUserActivationState(
      error: (clearError ? null : error ?? this.error),
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class UpdateUserActivationViewModel extends ChangeNotifier{
  UserApiService userApiService;
  UpdateUserActivationState _state = UpdateUserActivationState();
  UpdateUserActivationState get state => _state;

  UpdateUserActivationViewModel({required this.userApiService});

  Future<void> updateUserActivation(int userID, bool activation) async {
    try {
      _state = _state.copyWith(isLoading: true,clearError: true);
      notifyListeners();

      await userApiService.updateUserActivation(userID, activation);
    } on DioException catch (e) {
      _state = _state.copyWith(error: 'Failed Update Activation:\n${e.response!.data.toString()}');
    }
    catch (e) {
      _state = _state.copyWith(error: 'Failed Update Activation:\n${e.toString()}');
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
}