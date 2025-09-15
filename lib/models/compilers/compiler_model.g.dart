// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compiler_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompilerModel _$CompilerModelFromJson(Map<String, dynamic> json) =>
    CompilerModel(
      language: json['language'] as String,
      compilerName: json['compilerName'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$CompilerModelToJson(CompilerModel instance) =>
    <String, dynamic>{
      'language': instance.language,
      'compilerName': instance.compilerName,
      'name': instance.name,
    };
