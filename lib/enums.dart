import 'package:flutter/material.dart';

enum UserRoles { System, User }
enum TryingStatusOfProblem { NotTry, Tried ,Solved}
enum Difficulty { Easy, Medium, Hard}
enum VisionScope { onlyme, all}
enum SubmissionStatus {
  Accepted , WrongAnswer,
  CompilationError,
  RunTimeError, TimeLimitExceeded
}

TryingStatusOfProblem? stringToTryingStatusOfProblem (String? str) {
  if (str == "Tried") return TryingStatusOfProblem.Tried;
  if (str == "NotTry") return TryingStatusOfProblem.NotTry;
  if (str == "Solved") return TryingStatusOfProblem.Solved;
  return null;
}

Difficulty? stringToDifficulty (String str) {
  if (str == "Easy") return Difficulty.Easy;
  if (str == "Medium") return Difficulty.Medium;
  if (str == "Hard") return Difficulty.Hard;
  return null;
}

Color difficultyToColor(Difficulty difficulty) {
  switch (difficulty) {
    case Difficulty.Easy:
      return Colors.green;
    case Difficulty.Medium:
      return Colors.orange;
    case Difficulty.Hard:
      return Colors.red;
  }
}


Color? tryingStatusToColor(TryingStatusOfProblem? tryingStatus) {
  if (tryingStatus == null) return null;
  switch (tryingStatus) {
    case TryingStatusOfProblem.NotTry:
      return Colors.orange;
    case TryingStatusOfProblem.Tried:
      return Colors.red;
    case TryingStatusOfProblem.Solved:
      return Colors.green;
  }
}


SubmissionStatus? stringToSubmissionStatus (String str) {
  if (str == "Accepted") return SubmissionStatus.Accepted;
  if (str == "WrongAnswer") return SubmissionStatus.WrongAnswer;
  if (str == "CompilationError") return SubmissionStatus.CompilationError;
  if (str == "RunTimeError") return SubmissionStatus.RunTimeError;
  if (str == "TimeLimitExceeded") return SubmissionStatus.TimeLimitExceeded;
  return null;
}

Color submissionStatusToColor(SubmissionStatus status) {
  switch (status) {
    case SubmissionStatus.Accepted:
      return Colors.green;
    case SubmissionStatus.WrongAnswer:
      return Colors.red;
    case SubmissionStatus.CompilationError:
      return Colors.orange;
    case SubmissionStatus.RunTimeError:
      return Colors.deepPurple;
    case SubmissionStatus.TimeLimitExceeded:
      return Colors.blue;
  }

}

// مثال للاستخدام:
// Color color = getSubmissionColor(SubmissionStatus.accepted);