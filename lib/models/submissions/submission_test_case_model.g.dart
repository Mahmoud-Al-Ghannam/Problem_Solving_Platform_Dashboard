// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submission_test_case_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmissionTestCaseModel _$SubmissionTestCaseModelFromJson(
  Map<String, dynamic> json,
) => SubmissionTestCaseModel(
  submissionTestCaseID: (json['submissionTestCaseID'] as num).toInt(),
  submissionID: (json['submissionID'] as num).toInt(),
  testCaseID: (json['testCaseID'] as num).toInt(),
  status: $enumDecode(_$SubmissionStatusEnumMap, json['status']),
  executionTimeMilliseconds: (json['executionTimeMilliseconds'] as num).toInt(),
  input: json['input'] as String,
  expectedOutput: json['expectedOutput'] as String,
  output: json['output'] as String,
);

Map<String, dynamic> _$SubmissionTestCaseModelToJson(
  SubmissionTestCaseModel instance,
) => <String, dynamic>{
  'submissionTestCaseID': instance.submissionTestCaseID,
  'submissionID': instance.submissionID,
  'testCaseID': instance.testCaseID,
  'status': _$SubmissionStatusEnumMap[instance.status]!,
  'executionTimeMilliseconds': instance.executionTimeMilliseconds,
  'input': instance.input,
  'expectedOutput': instance.expectedOutput,
  'output': instance.output,
};

const _$SubmissionStatusEnumMap = {
  SubmissionStatus.Accepted: 'Accepted',
  SubmissionStatus.WrongAnswer: 'WrongAnswer',
  SubmissionStatus.CompilationError: 'CompilationError',
  SubmissionStatus.RunTimeError: 'RunTimeError',
  SubmissionStatus.TimeLimitExceeded: 'TimeLimitExceeded',
};
