import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../../helper_methods.dart';
import '../../models/statistics/user_activity_statistics_model.dart';
import '../../models/statistics/user_statistics_model.dart';
import '../../services/statistics_api_service.dart';

class GetUserActivityStatisticsState {
  final UserActivityStatisticsModel? userActivityStatisticsModel;
  final int userID;
  final bool isLoading;
  final String? error;

  const GetUserActivityStatisticsState({
    this.userID = -1,
    this.userActivityStatisticsModel,
    this.isLoading = false,
    this.error,
  });

  GetUserActivityStatisticsState copyWith({
    int? userID,
    UserActivityStatisticsModel? userActivityStatisticsModel,
    bool clearStatisticsModel = false,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return GetUserActivityStatisticsState(
      userID: userID ?? this.userID,
      error: clearError ? null : error ?? this.error,
      userActivityStatisticsModel:
      clearStatisticsModel
          ? null
          : userActivityStatisticsModel ?? this.userActivityStatisticsModel,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class GetUserActivityStatisticsViewModel extends ChangeNotifier {
  GetUserActivityStatisticsState _state = GetUserActivityStatisticsState();

  GetUserActivityStatisticsState get state => _state;

  StatisticsApiService statisticsApiService;

  GetUserActivityStatisticsViewModel({required this.statisticsApiService});

  Future<void> getUserActivityStatistics(int userID) async {
    try {
      _state = _state.copyWith(
        isLoading: true,
        clearError: true,
        userID: userID,
      );
      notifyListeners();

      var x = await statisticsApiService.getUserActivityStatistics(userID);
      _state = _state.copyWith(userActivityStatisticsModel: x);
    } on DioException catch (e) {
      String error = getErrorFromDioException(e);
      _state = _state.copyWith(error: error);
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed getting user activity statistics:\n${e.toString()}',
      );
    } finally {
      _state = _state.copyWith(isLoading: false);
      notifyListeners();
    }

    return Future.value();
  }
}
