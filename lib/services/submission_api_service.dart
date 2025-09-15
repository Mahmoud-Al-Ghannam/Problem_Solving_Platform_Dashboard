
import 'package:dio/dio.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/models/submissions/short_submission_model.dart';
import 'package:problem_solving_dashboard/models/submissions/submit_model.dart';

import '../models/page_model.dart';
import '../models/submissions/submission_model.dart';

class _Endpoints {
  String submit = "api/v1/submissions/submit";
  String changeVisionScope = "api/v1/submissions/change-vision-scope";

  String getAllSubmissions({
    required int page,
    required int limit,
    int? userID,
    int? problemID,
    VisionScope? scope,
  }) {
    String endpoint = "api/v1/submissions?page=$page&limit=$limit";
    endpoint += userID != null ? "&userId=$userID" : "";
    endpoint += problemID != null ? "&problemId=$problemID" : "";
    endpoint += scope != null ? "&scope=${scope.name}" : "";

    return endpoint;
  }

  String getDetailedSubmissionByID(int submissionID) =>
      "api/v1/submissions/details/$submissionID";
}

class SubmissionApiService {
  final endpoints = _Endpoints();
  Dio dio;

  SubmissionApiService({required this.dio});

  Future<int> submit(SubmitModel submitModel) async {
    var response = await dio.post(endpoints.submit, data: submitModel.toJson());
    int submissionID = response.data;

    return submissionID;
  }

  Future<PageModel<ShortSubmissionModel>> getAllSubmissions({
    required int page,
    required int limit,
    int? userID,
    int? problemID,
    VisionScope? scope,
  }) async {
    String endpoint = endpoints.getAllSubmissions(
      page: page,
      limit: limit,
      userID: userID,
      problemID: problemID,
      scope: scope,
    );

    var response = await dio.get(endpoint);

    List<ShortSubmissionModel> submissions = [];
    List<dynamic> data = response.data["items"];

    for (var item in data) {
      Map<String, dynamic> itemData = item;
      submissions.add(ShortSubmissionModel.fromJson(itemData));
    }
    PageModel<ShortSubmissionModel> submissionsPage = PageModel(
      items: submissions,
      totalItems: response.data["totalItems"],
      totalPages: response.data["totalPages"],
      currentPage: response.data["currentPage"],
      hasMore: response.data["hasMore"],
    );

    return submissionsPage;
  }

  Future<SubmissionModel> getDetailedSubmissionByID (int submissionID) async {
    String endpoint = endpoints.getDetailedSubmissionByID(submissionID);
    var response = await dio.get(endpoint);
    return SubmissionModel.fromJson(response.data);
  }

}
