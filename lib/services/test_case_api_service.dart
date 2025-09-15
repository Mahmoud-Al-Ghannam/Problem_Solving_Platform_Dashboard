import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../models/test_cases/test_case_model.dart';

class _Endpoints {
  String getAllTestCases(
      {required int problemID, bool? isPublic, bool? isSample}) {
    String endpoint = "api/v1/test-cases?ProblemID=$problemID";
    if (isPublic != null) {
      endpoint += "&IsPublic=$isPublic";
    }
    if (isSample != null) {
      endpoint += "&IsSample=$isSample";
    }

    return endpoint;
  }
}

class TestCaseApiService {
  final endpoints = _Endpoints();

  Dio dio;

  TestCaseApiService({required this.dio});

  Future<List<TestCaseModel>> getAllTestCases(
      {required int problemID, bool? isPublic, bool? isSample}) async {
    String endpoint = endpoints.getAllTestCases(
        problemID: problemID, isPublic: isPublic, isSample: isSample);

    var response = await dio.get(endpoint);
    List<TestCaseModel> testCases =
        (response.data as List<dynamic>).map((e) {
          return TestCaseModel.fromJson(e as Map<String,dynamic>);
        }).toList();

    return testCases;
  }
}
