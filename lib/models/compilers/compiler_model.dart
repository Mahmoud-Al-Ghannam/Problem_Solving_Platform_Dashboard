import 'package:json_annotation/json_annotation.dart';
part 'compiler_model.g.dart';

@JsonSerializable()
class CompilerModel {
  final String language, compilerName, name;

  CompilerModel({
    required this.language,
    required this.compilerName,
    required this.name,
  });

  CompilerModel copyWith({
    String? language,
    String? compilerName,
    String? name,
  }) {
    return CompilerModel(
      language: language ?? this.language,
      compilerName: compilerName ?? this.compilerName,
      name: name ?? this.name,
    );
  }

  Map<String,dynamic> toJson () => _$CompilerModelToJson(this);
  factory CompilerModel.fromJson (Map<String,dynamic> json) => _$CompilerModelFromJson(json);
}
