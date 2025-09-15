import 'package:json_annotation/json_annotation.dart';

import '../../enums.dart';
import '../test_cases/new_test_case_model.dart';

part 'update_problem_model.g.dart';

@JsonSerializable()
class UpdateProblemModel {
  final int problemID;
  final String title,
      generalDescription,
      inputDescription,
      outputDescription;
  final String? note, tutorial;
  final Difficulty difficulty;
  final List<int> tagIDs;

  const UpdateProblemModel({
    required this.problemID,
    required this.title,
    required this.generalDescription,
    required this.inputDescription,
    required this.outputDescription,
    required this.note,
    required this.tutorial,
    required this.difficulty,
    required this.tagIDs,
  });

  UpdateProblemModel copyWith({
    int? problemID,
    String? title,
    String? generalDescription,
    String? inputDescription,
    String? outputDescription,
    String? note,
    bool clearNote = false,
    String? tutorial,
    bool clearTutorial = false,
    Difficulty? difficulty,
    List<int>? tagIDs,
  }) {
    return UpdateProblemModel(
      problemID: problemID ?? this.problemID,
      title: title ?? this.title,
      generalDescription: generalDescription ?? this.generalDescription,
      inputDescription: inputDescription ?? this.inputDescription,
      outputDescription: outputDescription ?? this.outputDescription,
      note: (clearNote ? null : note ?? this.note),
      tutorial: (clearTutorial ? null : tutorial ?? this.tutorial),
      difficulty: difficulty ?? this.difficulty,
      tagIDs: tagIDs ?? this.tagIDs,
    );
  }

  Map<String, dynamic> toJson() => _$UpdateProblemModelToJson(this);

  factory UpdateProblemModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateProblemModelFromJson(json);
}
