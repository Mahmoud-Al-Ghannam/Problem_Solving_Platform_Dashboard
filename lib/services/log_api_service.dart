import 'dart:math';

import 'package:dio/dio.dart';

import '../models/logs/request_api_log_model.dart';
import '../models/page_model.dart';

class _Endpoints {
  String getAllLogs({
    required int page,
    required int limit,
    String? requestType,
    String? username,
    String? endpoint,
    int? statusCode,
  }) {
    String url =
        "api/v1/request-api-logs/dashboard?page=$page&limit=$limit";
    url += (username != null ? "&username=$username" : "");
    url += (endpoint != null ? "&endpoint=$endpoint" : "");
    url += (requestType != null ? "&requestType=$requestType" : "");
    url += (statusCode != null ? "&statusCode=$statusCode" : "");

    return url;
  }
}

class LogApiService {
  Dio dio;
  _Endpoints endpoints = _Endpoints();

  LogApiService({required this.dio});

  Future<PageModel<RequestApiLogModel>> getAllRequestApiLogs({
    required int page,
    required int limit,
    int? statusCode,
    String? requestType,
    String? username,
    String? endpoint,
  }) async {
    String url = endpoints.getAllLogs(
      page: page,
      limit: limit,
      username: username,
      endpoint: endpoint,
      requestType: requestType,
      statusCode: statusCode,
    );

    List<RequestApiLogModel> logs = [];
    final response = await dio.get(url);
    List<dynamic> data = response.data["items"];

    for (var item in data) {
      Map<String, dynamic> itemData = item;
      logs.add(RequestApiLogModel.fromJson(itemData));
    }
    PageModel<RequestApiLogModel> logsPage = PageModel(
      items: logs,
      totalItems: response.data["totalItems"],
      totalPages: response.data["totalPages"],
      currentPage: response.data["currentPage"],
      hasMore: response.data["hasMore"],
    );

    return logsPage;

  }
}
