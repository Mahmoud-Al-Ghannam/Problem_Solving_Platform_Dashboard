// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'test_case_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestCaseModel _$TestCaseModelFromJson(Map<String, dynamic> json) =>
    TestCaseModel(
      testCaseID: (json['testCaseID'] as num).toInt(),
      problemID: (json['problemID'] as num).toInt(),
      input: json['input'] as String,
      output: json['output'] as String,
      isPublic: json['isPublic'] as bool,
      isSample: json['isSample'] as bool,
    );

Map<String, dynamic> _$TestCaseModelToJson(TestCaseModel instance) =>
    <String, dynamic>{
      'testCaseID': instance.testCaseID,
      'problemID': instance.problemID,
      'input': instance.input,
      'output': instance.output,
      'isPublic': instance.isPublic,
      'isSample': instance.isSample,
    };
