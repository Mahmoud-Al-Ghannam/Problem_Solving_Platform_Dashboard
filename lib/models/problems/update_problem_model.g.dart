// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_problem_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateProblemModel _$UpdateProblemModelFromJson(Map<String, dynamic> json) =>
    UpdateProblemModel(
      problemID: (json['problemID'] as num).toInt(),
      title: json['title'] as String,
      generalDescription: json['generalDescription'] as String,
      inputDescription: json['inputDescription'] as String,
      outputDescription: json['outputDescription'] as String,
      note: json['note'] as String?,
      tutorial: json['tutorial'] as String?,
      difficulty: $enumDecode(_$DifficultyEnumMap, json['difficulty']),
      tagIDs:
          (json['tagIDs'] as List<dynamic>)
              .map((e) => (e as num).toInt())
              .toList(),
    );

Map<String, dynamic> _$UpdateProblemModelToJson(UpdateProblemModel instance) =>
    <String, dynamic>{
      'problemID': instance.problemID,
      'title': instance.title,
      'generalDescription': instance.generalDescription,
      'inputDescription': instance.inputDescription,
      'outputDescription': instance.outputDescription,
      'note': instance.note,
      'tutorial': instance.tutorial,
      'difficulty': _$DifficultyEnumMap[instance.difficulty]!,
      'tagIDs': instance.tagIDs,
    };

const _$DifficultyEnumMap = {
  Difficulty.Easy: 'Easy',
  Difficulty.Medium: 'Medium',
  Difficulty.Hard: 'Hard',
};
