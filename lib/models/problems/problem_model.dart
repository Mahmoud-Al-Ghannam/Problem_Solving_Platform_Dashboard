import 'package:json_annotation/json_annotation.dart';
import 'package:problem_solving_dashboard/models/test_cases/test_case_model.dart';
import '../../enums.dart';
import '../tags/tag_model.dart';
part 'problem_model.g.dart';

@JsonSerializable()
class ProblemModel {
  final int problemID;
  final String compilerName;
  final int createdByID;
  final String createdByUsername;
  final int? deletedByID;
  final String? deletedByUsername;
  final DateTime createdAt;
  final DateTime? deletedAt;
  final String title;
  final String generalDescription;
  final String inputDescription;
  final String outputDescription;
  final String? note;
  final String? tutorial;
  final String solutionCode;
  final int timeLimitMilliseconds;
  final bool isSystemProblem;
  final Difficulty difficulty;
  final List<TestCaseModel> sampleTestCases;
  final List<TagModel> tags;

  ProblemModel({
    required this.problemID,
    required this.compilerName,
    required this.createdByID,
    required this.createdByUsername,
    required this.deletedByID,
    required this.deletedByUsername,
    required this.createdAt,
    required this.deletedAt,
    required this.title,
    required this.generalDescription,
    required this.inputDescription,
    required this.outputDescription,
    required this.note,
    required this.tutorial,
    required this.solutionCode,
    required this.timeLimitMilliseconds,
    required this.isSystemProblem,
    required this.difficulty,
    required this.sampleTestCases,
    required this.tags,
  });

  factory ProblemModel.fromJson (Map<String,dynamic> json) => _$ProblemModelFromJson(json);
  Map<String,dynamic> toJson () => _$ProblemModelToJson(this);

}
