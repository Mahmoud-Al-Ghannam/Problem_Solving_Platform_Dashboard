// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_test_case_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewTestCaseModel _$NewTestCaseModelFromJson(Map<String, dynamic> json) =>
    NewTestCaseModel(
      input: json['input'] as String,
      isPublic: json['isPublic'] as bool,
      isSample: json['isSample'] as bool,
    );

Map<String, dynamic> _$NewTestCaseModelToJson(NewTestCaseModel instance) =>
    <String, dynamic>{
      'input': instance.input,
      'isPublic': instance.isPublic,
      'isSample': instance.isSample,
    };
