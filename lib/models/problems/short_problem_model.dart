import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/models/tags/tag_model.dart';

class ShortProblemModel {
  late final int problemID;
  late final int createdByID;
  late final String createdByUsername;
  late final int? deletedByID;
  late final String? deletedByUsername;
  late final String title;
  late final String generalDescription;
  late final bool isSystemProblem;
  late final Difficulty difficulty;
  late final TryingStatusOfProblem? tryingStatus;
  late final List<TagModel> tags;
  late final int solutionsCount;
  late final int attemptsCount;

  ShortProblemModel({
    required this.problemID,
    required this.createdByID,
    required this.createdByUsername,
    this.deletedByID,
    this.deletedByUsername,
    required this.title,
    required this.generalDescription,
    required this.isSystemProblem,
    required this.difficulty,
    this.tryingStatus,
    required this.tags,
    required this.solutionsCount,
    required this.attemptsCount,
  });

  ShortProblemModel.fromJson(Map<String, dynamic> json) {
    problemID = json["problemID"];
    createdByID = json["createdByID"];
    createdByUsername = json["createdByUsername"];
    deletedByID = json["deletedByID"];
    deletedByUsername = json["deletedByUsername"];
    title = json["title"];
    generalDescription = json["generalDescription"];
    isSystemProblem = json["isSystemProblem"];
    difficulty = json["difficulty"] == "Easy" ? Difficulty.Easy
        : json["difficulty"] == "Medium" ? Difficulty.Medium
        : json["difficulty"] == "Hard" ? Difficulty.Hard
        : Difficulty.Easy;

    tryingStatus = stringToTryingStatusOfProblem(json["tryingStatus"]);

    List<dynamic> tagsData = json["tags"];
    tags = [];
    for (var dataItem in tagsData) {
      tags.add(TagModel.fromJson(dataItem));
    }
    solutionsCount = json["solutionsCount"];
    attemptsCount = json["attemptsCount"];
  }
}
