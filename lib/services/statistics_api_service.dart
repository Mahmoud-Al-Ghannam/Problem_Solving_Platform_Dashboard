import 'package:dio/dio.dart';
import 'package:problem_solving_dashboard/models/statistics/statistics_model.dart';
import 'package:problem_solving_dashboard/models/statistics/user_activity_statistics_model.dart';

import '../models/statistics/user_statistics_model.dart';

class _Endpoints {
  String getStatistics = "api/v1/statistics";
  String getUserStatistics (int userID) => "api/v1/statistics/users/$userID";
  String getUserActivityStatistics (int userID) => "api/v1/statistics/users/$userID/activity";
}

class StatisticsApiService {
  final endpoints = _Endpoints();

  Dio dio;

  StatisticsApiService ({required this.dio});


  Future<StatisticsModel> getStatistics () async {
    var response = await dio.get(endpoints.getStatistics);
    Map<String, dynamic> jsonData = response.data;

    return StatisticsModel.fromJson(jsonData);
  }

  Future<UserStatisticsModel> getUserStatistics (int userID) async {
    var response = await dio.get(endpoints.getUserStatistics(userID));
    Map<String, dynamic> jsonData = response.data;

    return UserStatisticsModel.fromJson(jsonData);
  }

  Future<UserActivityStatisticsModel> getUserActivityStatistics (int userID) async {
    var response = await dio.get(endpoints.getUserActivityStatistics(userID));
    Map<String, dynamic> jsonData = response.data;

    return UserActivityStatisticsModel.fromJson(jsonData);
  }
}