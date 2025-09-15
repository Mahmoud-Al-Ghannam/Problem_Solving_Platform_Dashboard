import 'package:json_annotation/json_annotation.dart';
import 'package:problem_solving_dashboard/enums.dart';
part 'short_submission_model.g.dart';

@JsonSerializable()
class ShortSubmissionModel {
  final int submissionID;
  final int userID;
  final String username;
  final int problemID;
  final String problemTitle;
  final String compilerName;
  final SubmissionStatus status;
  final int executionTimeMilliseconds;
  final DateTime submittedAt;
  final VisionScope visionScope;

  ShortSubmissionModel({
    required this.submissionID,
    required this.userID,
    required this.username,
    required this.problemID,
    required this.problemTitle,
    required this.compilerName,
    required this.status,
    required this.executionTimeMilliseconds,
    required this.submittedAt,
    required this.visionScope,
  });

  ShortSubmissionModel copyWith({
    int? submissionID,
    int? userID,
    String? username,
    int? problemID,
    String? problemTitle,
    String? compilerName,
    SubmissionStatus? status,
    int? executionTimeMilliseconds,
    DateTime? submittedAt,
    VisionScope? visionScope,
  }) {
    return ShortSubmissionModel(
      submissionID: submissionID ?? this.submissionID,
      userID: userID ?? this.userID,
      username: username ?? this.username,
      problemID: problemID ?? this.problemID,
      problemTitle: problemTitle ?? this.problemTitle,
      compilerName: compilerName ?? this.compilerName,
      status: status ?? this.status,
      executionTimeMilliseconds:
          executionTimeMilliseconds ?? this.executionTimeMilliseconds,
      submittedAt: submittedAt ?? this.submittedAt,
      visionScope: visionScope ?? this.visionScope,
    );
  }

  Map<String,dynamic> toJson () => _$ShortSubmissionModelToJson(this);
  factory ShortSubmissionModel.fromJson (Map<String,dynamic> json) => _$ShortSubmissionModelFromJson(json);
}
