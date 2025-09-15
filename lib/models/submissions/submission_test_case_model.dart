import 'package:json_annotation/json_annotation.dart';

import '../../enums.dart';
part 'submission_test_case_model.g.dart';

@JsonSerializable()
class SubmissionTestCaseModel {
  final int submissionTestCaseID;
  final int submissionID;
  final int testCaseID;
  final SubmissionStatus status;
  final int executionTimeMilliseconds;
  final String input;
  final String expectedOutput;
  final String output;

  const SubmissionTestCaseModel({
    required this.submissionTestCaseID,
    required this.submissionID,
    required this.testCaseID,
    required this.status,
    required this.executionTimeMilliseconds,
    required this.input,
    required this.expectedOutput,
    required this.output,
  });

  SubmissionTestCaseModel copyWith({
    int? submissionTestCaseID,
    int? submissionID,
    int? testCaseID,
    SubmissionStatus? status,
    int? executionTimeMilliseconds,
    String? input,
    String? expectedOutput,
    String? output,
  }) {
    return SubmissionTestCaseModel(
      submissionTestCaseID: submissionTestCaseID ?? this.submissionTestCaseID,
      submissionID: submissionID ?? this.submissionID,
      testCaseID: testCaseID ?? this.testCaseID,
      status: status ?? this.status,
      executionTimeMilliseconds:
          executionTimeMilliseconds ?? this.executionTimeMilliseconds,
      input: input ?? this.input,
      expectedOutput: expectedOutput ?? this.expectedOutput,
      output: output ?? this.output,
    );
  }

  Map<String,dynamic> toJson () => _$SubmissionTestCaseModelToJson(this);
  factory SubmissionTestCaseModel.fromJson(Map<String,dynamic> json) => _$SubmissionTestCaseModelFromJson(json);
}
