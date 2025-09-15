// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TagModel _$TagModelFromJson(Map<String, dynamic> json) => TagModel(
  tagID: (json['tagID'] as num).toInt(),
  name: json['name'] as String,
);

Map<String, dynamic> _$TagModelToJson(TagModel instance) => <String, dynamic>{
  'tagID': instance.tagID,
  'name': instance.name,
};
