import 'package:flutter/cupertino.dart';

class AuthTokenViewModel extends ChangeNotifier {
  String? token;
  bool isLoading = false;
  String? error;

  void putToken(String token) {
    this.token = token;
    notifyListeners();
  }

  Future<void> putTokenAsync(Future<String> Function() futureToken) async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      token = await futureToken();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
