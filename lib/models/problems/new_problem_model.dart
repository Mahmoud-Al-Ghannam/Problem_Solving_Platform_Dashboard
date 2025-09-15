import 'package:json_annotation/json_annotation.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/models/test_cases/new_test_case_model.dart';

part 'new_problem_model.g.dart';

@JsonSerializable()
class NewProblemModel {
  final String compilerName,
      title,
      generalDescription,
      inputDescription,
      outputDescription,
      solutionCode;
  final String? note, tutorial;
  final Difficulty difficulty;
  final int timeLimitMilliseconds;
  final List<int> tagIDs;
  final List<NewTestCaseModel> testCases;

  NewProblemModel({
    required this.compilerName,
    required this.title,
    required this.generalDescription,
    required this.inputDescription,
    required this.outputDescription,
    required this.solutionCode,
    required this.note,
    required this.tutorial,
    required this.difficulty,
    required this.timeLimitMilliseconds,
    required this.tagIDs,
    required this.testCases,
  });

  NewProblemModel copyWith({
    String? compilerName,
    String? title,
    String? generalDescription,
    String? inputDescription,
    String? outputDescription,
    String? solutionCode,
    String? note,
    bool clearNote = false,
    String? tutorial,
    bool clearTutorial = false,
    Difficulty? difficulty,
    int? timeLimitMilliseconds,
    List<int>? tagIDs,
    List<NewTestCaseModel>? testCases,
  }) {
    return NewProblemModel(
      compilerName: compilerName ?? this.compilerName,
      title: title ?? this.title,
      generalDescription: generalDescription ?? this.generalDescription,
      inputDescription: inputDescription ?? this.inputDescription,
      outputDescription: outputDescription ?? this.outputDescription,
      solutionCode: solutionCode ?? this.solutionCode,
      note: (clearNote ? null : note ?? this.note),
      tutorial: (clearTutorial ? null : tutorial ?? this.tutorial),
      difficulty: difficulty ?? this.difficulty,
      timeLimitMilliseconds:
          timeLimitMilliseconds ?? this.timeLimitMilliseconds,
      tagIDs: tagIDs ?? this.tagIDs,
      testCases: testCases ?? this.testCases,
    );
  }

  Map<String, dynamic> toJson() => _$NewProblemModelToJson(this);

  factory NewProblemModel.fromJson(Map<String, dynamic> json) =>
      _$NewProblemModelFromJson(json);
}
