// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'problem_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProblemModel _$ProblemModelFromJson(Map<String, dynamic> json) => ProblemModel(
  problemID: (json['problemID'] as num).toInt(),
  compilerName: json['compilerName'] as String,
  createdByID: (json['createdByID'] as num).toInt(),
  createdByUsername: json['createdByUsername'] as String,
  deletedByID: (json['deletedByID'] as num?)?.toInt(),
  deletedByUsername: json['deletedByUsername'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  deletedAt:
      json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
  title: json['title'] as String,
  generalDescription: json['generalDescription'] as String,
  inputDescription: json['inputDescription'] as String,
  outputDescription: json['outputDescription'] as String,
  note: json['note'] as String?,
  tutorial: json['tutorial'] as String?,
  solutionCode: json['solutionCode'] as String,
  timeLimitMilliseconds: (json['timeLimitMilliseconds'] as num).toInt(),
  isSystemProblem: json['isSystemProblem'] as bool,
  difficulty: $enumDecode(_$DifficultyEnumMap, json['difficulty']),
  sampleTestCases:
      (json['sampleTestCases'] as List<dynamic>)
          .map((e) => TestCaseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
  tags:
      (json['tags'] as List<dynamic>)
          .map((e) => TagModel.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$ProblemModelToJson(ProblemModel instance) =>
    <String, dynamic>{
      'problemID': instance.problemID,
      'compilerName': instance.compilerName,
      'createdByID': instance.createdByID,
      'createdByUsername': instance.createdByUsername,
      'deletedByID': instance.deletedByID,
      'deletedByUsername': instance.deletedByUsername,
      'createdAt': instance.createdAt.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'title': instance.title,
      'generalDescription': instance.generalDescription,
      'inputDescription': instance.inputDescription,
      'outputDescription': instance.outputDescription,
      'note': instance.note,
      'tutorial': instance.tutorial,
      'solutionCode': instance.solutionCode,
      'timeLimitMilliseconds': instance.timeLimitMilliseconds,
      'isSystemProblem': instance.isSystemProblem,
      'difficulty': _$DifficultyEnumMap[instance.difficulty]!,
      'sampleTestCases': instance.sampleTestCases,
      'tags': instance.tags,
    };

const _$DifficultyEnumMap = {
  Difficulty.Easy: 'Easy',
  Difficulty.Medium: 'Medium',
  Difficulty.Hard: 'Hard',
};
