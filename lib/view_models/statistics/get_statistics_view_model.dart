import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/models/statistics/statistics_model.dart';
import 'package:problem_solving_dashboard/services/statistics_api_service.dart';

import '../../helper_methods.dart';

class GetStatisticsState {
  final StatisticsModel? statisticsModel;
  final bool isLoading;
  final String? error;

  const GetStatisticsState({
    this.statisticsModel,
    this.isLoading = false,
    this.error,
  });

  GetStatisticsState copyWith({
    StatisticsModel? statisticsModel,
    bool clearStatisticsModel = false,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return GetStatisticsState(
      error: clearError ? null : error ?? this.error,
      statisticsModel:
          clearStatisticsModel ? null : statisticsModel ?? this.statisticsModel,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class GetStatisticsViewModel extends ChangeNotifier {
  GetStatisticsState _state = GetStatisticsState();

  GetStatisticsState get state => _state;

  StatisticsApiService statisticsApiService;

  GetStatisticsViewModel({required this.statisticsApiService});

  Future<void> getStatistics() async {
    try {
      _state = _state.copyWith(isLoading: true, clearError: true);
      notifyListeners();

      var x = await statisticsApiService.getStatistics();
      _state = _state.copyWith(statisticsModel: x);
    } on DioException catch (e) {
      String error = getErrorFromDioException(e);
      _state = _state.copyWith(error: error);
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed getting statistics:\n${e.toString()}',
      );
    } finally {
      _state = _state.copyWith(isLoading: false);
      notifyListeners();
    }

    return Future.value();
  }
}
