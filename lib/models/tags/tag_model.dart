
import 'package:json_annotation/json_annotation.dart';
part 'tag_model.g.dart';

@JsonSerializable()
class TagModel {
  late final int tagID;
  late final String name;

  TagModel({required this.tagID, required this.name});


  TagModel copyWith({int? tagID, String? name}) {
    return TagModel(tagID: tagID ?? this.tagID, name: name ?? this.name);
  }

  factory TagModel.fromJson (Map<String,dynamic> json) => _$TagModelFromJson(json);
  Map<String,dynamic> toJson () => _$TagModelToJson(this);
}
