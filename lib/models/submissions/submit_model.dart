import 'package:problem_solving_dashboard/enums.dart';
import 'package:json_annotation/json_annotation.dart';

part 'submit_model.g.dart';

@JsonSerializable()
class SubmitModel {
  final int problemID;
  final String compilerName;
  final String code;
  final VisionScope visionScope;

  const SubmitModel({
    required this.problemID,
    required this.compilerName,
    required this.code,
    required this.visionScope,
  });

  SubmitModel copyWith({
    int? problemID,
    String? compilerName,
    String? code,
    VisionScope? visionScope,
  }) {
    return SubmitModel(
      problemID: problemID ?? this.problemID,
      compilerName: compilerName ?? this.compilerName,
      code: code ?? this.code,
      visionScope: visionScope ?? this.visionScope,
    );
  }

  factory SubmitModel.fromJson(Map<String, dynamic> json) =>
      _$SubmitModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubmitModelToJson(this);
}
