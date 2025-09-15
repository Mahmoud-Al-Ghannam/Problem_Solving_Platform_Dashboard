import 'package:json_annotation/json_annotation.dart';
part 'test_case_model.g.dart';

@JsonSerializable()
class TestCaseModel {
  final int testCaseID;
  final int problemID;
  final String input;
  final String output;
  final bool isPublic;
  final bool isSample;

  TestCaseModel({
    required this.testCaseID,
    required this.problemID,
    required this.input,
    required this.output,
    required this.isPublic,
    required this.isSample,
  });

  TestCaseModel copyWith({
    int? testCaseID,
    int? problemID,
    String? input,
    String? output,
    bool? isPublic,
    bool? isSample,
  }) {
    return TestCaseModel(
      testCaseID: testCaseID ?? this.testCaseID,
      problemID: problemID ?? this.problemID,
      input: input ?? this.input,
      output: output ?? this.output,
      isPublic: isPublic ?? this.isPublic,
      isSample: isSample ?? this.isSample,
    );
  }

  factory TestCaseModel.fromJson (Map<String,dynamic> json) => _$TestCaseModelFromJson(json);
  Map<String,dynamic> toJson () => _$TestCaseModelToJson(this);
}
