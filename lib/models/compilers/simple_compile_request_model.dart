import 'package:json_annotation/json_annotation.dart';

part 'simple_compile_request_model.g.dart';

@JsonSerializable()
class SimpleCompileRequestModel {
  final String source, compiler;
  final String? input;

  const SimpleCompileRequestModel({
    required this.source,
    required this.compiler,
    required this.input,
  });

  SimpleCompileRequestModel copyWith({
    String? source,
    String? compiler,
    String? input,
    bool clearInput = false,
  }) {
    return SimpleCompileRequestModel(
      source: source ?? this.source,
      compiler: compiler ?? this.compiler,
      input: clearInput ? null : input ?? this.input,
    );
  }

  factory SimpleCompileRequestModel.fromJson(Map<String, dynamic> json) =>
      _$SimpleCompileRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$SimpleCompileRequestModelToJson(this);
}
