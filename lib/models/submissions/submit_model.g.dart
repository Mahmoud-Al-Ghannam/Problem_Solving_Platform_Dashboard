// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitModel _$SubmitModelFromJson(Map<String, dynamic> json) => SubmitModel(
  problemID: (json['problemID'] as num).toInt(),
  compilerName: json['compilerName'] as String,
  code: json['code'] as String,
  visionScope: $enumDecode(_$VisionScopeEnumMap, json['visionScope']),
);

Map<String, dynamic> _$SubmitModelToJson(SubmitModel instance) =>
    <String, dynamic>{
      'problemID': instance.problemID,
      'compilerName': instance.compilerName,
      'code': instance.code,
      'visionScope': _$VisionScopeEnumMap[instance.visionScope]!,
    };

const _$VisionScopeEnumMap = {
  VisionScope.onlyme: 'onlyme',
  VisionScope.all: 'all',
};
