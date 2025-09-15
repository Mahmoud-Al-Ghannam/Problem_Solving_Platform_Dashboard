import 'package:dio/dio.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/models/page_model.dart';
import 'package:problem_solving_dashboard/models/problems/new_problem_model.dart';
import 'package:problem_solving_dashboard/models/problems/problem_model.dart';
import 'package:problem_solving_dashboard/models/problems/short_problem_model.dart';
import 'package:problem_solving_dashboard/models/problems/update_problem_model.dart';

class _Endpoints {
  String addNewProblem = "api/v1/problems";
  String updateProblem = "api/v1/problems";

  String getAllProblems({
    required int page,
    required int limit,
    String? title,
    Difficulty? difficulty,
    int? createdBy,
    bool? isSystemProblem,
    DateTime? createdAt,
    bool? isDeleted,
    String? tags,
    int? tryingStatusForUser,
    TryingStatusOfProblem? tryingStatus,
  }) {
    tags = tags?.replaceAll(',', '%2C');
    String endpoint = "api/v1/problems/dashboard?page=$page&limit=$limit";
    endpoint += (title != null ? "&title=$title" : "");
    endpoint +=
        (difficulty != null
            ? "&difficulty=${difficulty.name}"
            : "");
    endpoint += (createdBy != null ? "&createdBy=$createdBy" : "");
    endpoint +=
        (isSystemProblem != null ? "&isSystemProblem=$isSystemProblem" : "");
    endpoint += (createdAt != null ? "&createdAt=$createdAt" : "");
    endpoint += (isDeleted != null ? "&isDeleted=$isDeleted" : "");
    endpoint += (tags != null ? "&tagIDs=$tags" : "");
    endpoint +=
        (tryingStatusForUser != null
            ? "&tryingStatusForUser=$tryingStatusForUser"
            : "");
    endpoint +=
        (tryingStatus != null
            ? "&tryingStatus=${tryingStatus.name}"
            : "");

    return endpoint;
  }

  String getProblemByID(int problemID) => "api/v1/problems/$problemID";

  String deleteProblemByID(int problemID) => "api/v1/problems/$problemID";
}

class ProblemApiService {
  final endpoints = _Endpoints();

  Dio dio;

  ProblemApiService({required this.dio});

  Future<PageModel<ShortProblemModel>> getAllProblem({
    required int page,
    required int limit,
    String? title,
    Difficulty? difficulty,
    int? createdBy,
    bool? isSystemProblem,
    DateTime? createdAt,
    bool? isDeleted,
    String? tags,
    int? tryingStatusForUser,
    TryingStatusOfProblem? tryingStatus,
  }) async {
    String endpoint = endpoints.getAllProblems(
      page: page,
      limit: limit,
      title: title,
      difficulty: difficulty,
      createdBy: createdBy,
      createdAt: createdAt,
      isSystemProblem: isSystemProblem,
      isDeleted: isDeleted,
      tags: tags,
      tryingStatusForUser: tryingStatusForUser,
      tryingStatus: tryingStatus,
    );

    List<ShortProblemModel> problems = [];
    final response = await dio.get(endpoint);
    List<dynamic> data = response.data["items"];

    for (var item in data) {
      Map<String, dynamic> itemData = item;
      problems.add(ShortProblemModel.fromJson(itemData));
    }
    PageModel<ShortProblemModel> problemsPage = PageModel(
      items: problems,
      totalItems: response.data["totalItems"],
      totalPages: response.data["totalPages"],
      currentPage: response.data["currentPage"],
      hasMore: response.data["hasMore"],
    );

    return problemsPage;
  }

  Future<int> addNewProblem(NewProblemModel problem) async {
    var response = await dio.post(endpoints.addNewProblem, data: problem.toJson());
    int problemID = response.data;

    return problemID;
  }

  Future<void> updateProblem(UpdateProblemModel problem) async {
    await dio.put(endpoints.updateProblem, data: problem.toJson());
    return Future.value();
  }

  Future<ProblemModel> getProblemByID (int problemID) async {
    var response = await dio.get(endpoints.getProblemByID(problemID));
    Map<String, dynamic> jsonData = response.data;

    return ProblemModel.fromJson(jsonData);
  }

  Future<void> deleteProblemByID (int problemID) async {
    await dio.delete(endpoints.deleteProblemByID(problemID));
    return Future.value();
  }
}
