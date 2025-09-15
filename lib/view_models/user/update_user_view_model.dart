import 'dart:io';

import 'package:flutter/cupertino.dart';

import '../../services/user_api_service.dart';

class UpdateUserViewModel extends ChangeNotifier {
  UserApiService userApiService;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  String? _error;

  String? get error => _error;

  UpdateUserViewModel({required this.userApiService});

  Future<void> updateUser(File? image) async {
    try {
      _error = null;
      _isLoading = true;
      notifyListeners();

      await userApiService.updateUser(image);
    } catch (e) {
      _error = 'Failed Update User:\n${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }

    return Future.value();
  }
}
