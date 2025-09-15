// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'short_submission_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShortSubmissionModel _$ShortSubmissionModelFromJson(
  Map<String, dynamic> json,
) => ShortSubmissionModel(
  submissionID: (json['submissionID'] as num).toInt(),
  userID: (json['userID'] as num).toInt(),
  username: json['username'] as String,
  problemID: (json['problemID'] as num).toInt(),
  problemTitle: json['problemTitle'] as String,
  compilerName: json['compilerName'] as String,
  status: $enumDecode(_$SubmissionStatusEnumMap, json['status']),
  executionTimeMilliseconds: (json['executionTimeMilliseconds'] as num).toInt(),
  submittedAt: DateTime.parse(json['submittedAt'] as String),
  visionScope: $enumDecode(_$VisionScopeEnumMap, json['visionScope']),
);

Map<String, dynamic> _$ShortSubmissionModelToJson(
  ShortSubmissionModel instance,
) => <String, dynamic>{
  'submissionID': instance.submissionID,
  'userID': instance.userID,
  'username': instance.username,
  'problemID': instance.problemID,
  'problemTitle': instance.problemTitle,
  'compilerName': instance.compilerName,
  'status': _$SubmissionStatusEnumMap[instance.status]!,
  'executionTimeMilliseconds': instance.executionTimeMilliseconds,
  'submittedAt': instance.submittedAt.toIso8601String(),
  'visionScope': _$VisionScopeEnumMap[instance.visionScope]!,
};

const _$SubmissionStatusEnumMap = {
  SubmissionStatus.Accepted: 'Accepted',
  SubmissionStatus.WrongAnswer: 'WrongAnswer',
  SubmissionStatus.CompilationError: 'CompilationError',
  SubmissionStatus.RunTimeError: 'RunTimeError',
  SubmissionStatus.TimeLimitExceeded: 'TimeLimitExceeded',
};

const _$VisionScopeEnumMap = {
  VisionScope.onlyme: 'onlyme',
  VisionScope.all: 'all',
};
