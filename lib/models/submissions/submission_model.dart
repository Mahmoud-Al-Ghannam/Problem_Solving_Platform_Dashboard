import 'package:json_annotation/json_annotation.dart';
import 'package:problem_solving_dashboard/models/submissions/submission_test_case_model.dart';
import '../../enums.dart';

part 'submission_model.g.dart';

@JsonSerializable()
class SubmissionModel {
  final int submissionID;
  final int userID;
  final String username;
  final int problemID;
  final String problemTitle;
  final String compilerName;
  final String code;
  final SubmissionStatus status;
  final int executionTimeMilliseconds;
  final DateTime submittedAt;
  final VisionScope visionScope;
  final List<SubmissionTestCaseModel> submissionsTestCases;

  SubmissionModel({
    required this.submissionID,
    required this.userID,
    required this.username,
    required this.problemID,
    required this.problemTitle,
    required this.compilerName,
    required this.code,
    required this.status,
    required this.executionTimeMilliseconds,
    required this.submittedAt,
    required this.visionScope,
    required this.submissionsTestCases,
  });

  SubmissionModel copyWith({
    int? submissionID,
    int? userID,
    String? username,
    int? problemID,
    String? problemTitle,
    String? compilerName,
    String? code,
    SubmissionStatus? status,
    int? executionTimeMilliseconds,
    DateTime? submittedAt,
    VisionScope? visionScope,
    List<SubmissionTestCaseModel>? submissionsTestCases,
  }) {
    return SubmissionModel(
      submissionID: submissionID ?? this.submissionID,
      userID: userID ?? this.userID,
      username: username ?? this.username,
      problemID: problemID ?? this.problemID,
      problemTitle: problemTitle ?? this.problemTitle,
      compilerName: compilerName ?? this.compilerName,
      code: code ?? this.code,
      status: status ?? this.status,
      executionTimeMilliseconds:
          executionTimeMilliseconds ?? this.executionTimeMilliseconds,
      submittedAt: submittedAt ?? this.submittedAt,
      visionScope: visionScope ?? this.visionScope,
      submissionsTestCases: submissionsTestCases ?? this.submissionsTestCases,
    );
  }

  Map<String, dynamic> toJson() => _$SubmissionModelToJson(this);

  factory SubmissionModel.fromJson(Map<String, dynamic> json) {
    return SubmissionModel(
      submissionID: (json["submissionInfo"]["submissionID"] as num).toInt(),
      userID: (json["submissionInfo"]["userID"] as num).toInt(),
      username: json["submissionInfo"]["username"] as String,
      problemID: (json["submissionInfo"]["problemID"] as num).toInt(),
      problemTitle: json["submissionInfo"]["problemTitle"] as String,
      compilerName: json["submissionInfo"]["compilerName"] as String,
      code: json["submissionInfo"]["code"] as String,
      status: $enumDecode(
        _$SubmissionStatusEnumMap,
        json["submissionInfo"]['status'],
      ),
      executionTimeMilliseconds:
          (json["submissionInfo"]["executionTimeMilliseconds"] as num).toInt(),
      submittedAt: DateTime.parse(json["submissionInfo"]["submittedAt"] as String),
      visionScope: $enumDecode(
        _$VisionScopeEnumMap,
        json["submissionInfo"]['visionScope'],
      ),
      submissionsTestCases:
          (json["submissionsTestCases"] as List<dynamic>)
              .map((e) => SubmissionTestCaseModel.fromJson(e))
              .toList(),
    );
  }
}
