import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../../helper_methods.dart';
import '../../models/statistics/user_statistics_model.dart';
import '../../services/statistics_api_service.dart';

class GetUserStatisticsState {
  final UserStatisticsModel? userStatisticsModel;
  final int userID;
  final bool isLoading;
  final String? error;

  const GetUserStatisticsState({
    this.userID = -1,
    this.userStatisticsModel,
    this.isLoading = false,
    this.error,
  });

  GetUserStatisticsState copyWith({
    int? userID,
    UserStatisticsModel? userStatisticsModel,
    bool clearStatisticsModel = false,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return GetUserStatisticsState(
      userID: userID ?? this.userID,
      error: clearError ? null : error ?? this.error,
      userStatisticsModel:
          clearStatisticsModel
              ? null
              : userStatisticsModel ?? this.userStatisticsModel,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class GetUserStatisticsViewModel extends ChangeNotifier {
  GetUserStatisticsState _state = GetUserStatisticsState();

  GetUserStatisticsState get state => _state;

  StatisticsApiService statisticsApiService;

  GetUserStatisticsViewModel({required this.statisticsApiService});

  Future<void> getUserStatistics(int userID) async {
    try {
      _state = _state.copyWith(
        isLoading: true,
        clearError: true,
        userID: userID,
      );
      notifyListeners();

      var x = await statisticsApiService.getUserStatistics(userID);
      _state = _state.copyWith(userStatisticsModel: x);
    } on DioException catch (e) {
      String error = getErrorFromDioException(e);
      _state = _state.copyWith(error: error);
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed getting user statistics:\n${e.toString()}',
      );
    } finally {
      _state = _state.copyWith(isLoading: false);
      notifyListeners();
    }

    return Future.value();
  }
}
