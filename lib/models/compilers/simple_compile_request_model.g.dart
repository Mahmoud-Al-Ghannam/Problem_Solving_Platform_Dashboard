// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'simple_compile_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SimpleCompileRequestModel _$SimpleCompileRequestModelFromJson(
  Map<String, dynamic> json,
) => SimpleCompileRequestModel(
  source: json['source'] as String,
  compiler: json['compiler'] as String,
  input: json['input'] as String?,
);

Map<String, dynamic> _$SimpleCompileRequestModelToJson(
  SimpleCompileRequestModel instance,
) => <String, dynamic>{
  'source': instance.source,
  'compiler': instance.compiler,
  'input': instance.input,
};
