// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_problem_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewProblemModel _$NewProblemModelFromJson(Map<String, dynamic> json) =>
    NewProblemModel(
      compilerName: json['compilerName'] as String,
      title: json['title'] as String,
      generalDescription: json['generalDescription'] as String,
      inputDescription: json['inputDescription'] as String,
      outputDescription: json['outputDescription'] as String,
      solutionCode: json['solutionCode'] as String,
      note: json['note'] as String?,
      tutorial: json['tutorial'] as String?,
      difficulty: $enumDecode(_$DifficultyEnumMap, json['difficulty']),
      timeLimitMilliseconds: (json['timeLimitMilliseconds'] as num).toInt(),
      tagIDs:
          (json['tagIDs'] as List<dynamic>)
              .map((e) => (e as num).toInt())
              .toList(),
      testCases:
          (json['testCases'] as List<dynamic>)
              .map((e) => NewTestCaseModel.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$NewProblemModelToJson(NewProblemModel instance) =>
    <String, dynamic>{
      'compilerName': instance.compilerName,
      'title': instance.title,
      'generalDescription': instance.generalDescription,
      'inputDescription': instance.inputDescription,
      'outputDescription': instance.outputDescription,
      'solutionCode': instance.solutionCode,
      'note': instance.note,
      'tutorial': instance.tutorial,
      'difficulty': _$DifficultyEnumMap[instance.difficulty]!,
      'timeLimitMilliseconds': instance.timeLimitMilliseconds,
      'tagIDs': instance.tagIDs,
      'testCases': instance.testCases,
    };

const _$DifficultyEnumMap = {
  Difficulty.Easy: 'Easy',
  Difficulty.Medium: 'Medium',
  Difficulty.Hard: 'Hard',
};
