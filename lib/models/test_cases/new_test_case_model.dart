import 'package:json_annotation/json_annotation.dart';

part 'new_test_case_model.g.dart';

@JsonSerializable()
class NewTestCaseModel {
  final String input;
  final bool isPublic, isSample;

  NewTestCaseModel({
    required this.input,
    required this.isPublic,
    required this.isSample,
  });

  NewTestCaseModel copyWith({String? input, bool? isPublic, bool? isSample}) {
    return NewTestCaseModel(
      input: input ?? this.input,
      isPublic: isPublic ?? this.isPublic,
      isSample: isSample ?? this.isSample,
    );
  }

  Map<String, dynamic> toJson() => _$NewTestCaseModelToJson(this);

  factory NewTestCaseModel.fromJson(Map<String, dynamic> json) =>
      _$NewTestCaseModelFromJson(json);
}
