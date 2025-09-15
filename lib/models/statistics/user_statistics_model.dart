import 'package:problem_solving_dashboard/enums.dart';
import 'package:tuple/tuple.dart';

class UserStatisticsModel {
  final int numberOfSolvedProblem, numberOfSubmissions, numberOfCreatedProblem;
  final double acceptanceRate;
  final List<Tuple2<String,int>>
  numberOfSolvedProblemsByDifficulty;
  final List<Tuple2<String,int>> numberOfSolvedProblemsByTag;
  final List<Tuple2<String,int>> numberOfSubmissionsByStatus;

  const UserStatisticsModel({
    required this.numberOfSolvedProblem,
    required this.numberOfSubmissions,
    required this.numberOfCreatedProblem,
    required this.acceptanceRate,
    required this.numberOfSolvedProblemsByDifficulty,
    required this.numberOfSolvedProblemsByTag,
    required this.numberOfSubmissionsByStatus,
  });

  UserStatisticsModel copyWith({
    int? numberOfSolvedProblem,
    int? numberOfSubmissions,
    int? numberOfCreatedProblem,
    double? acceptanceRate,
    List<Tuple2<String,int>>?
    numberOfSolvedProblemsByDifficulty,
    List<Tuple2<String,int>>? numberOfSolvedProblemsByTag,
    List<Tuple2<String,int>>? numberOfSubmissionsByStatus,
  }) {
    return UserStatisticsModel(
      numberOfSolvedProblem:
          numberOfSolvedProblem ?? this.numberOfSolvedProblem,
      numberOfSubmissions: numberOfSubmissions ?? this.numberOfSubmissions,
      numberOfCreatedProblem:
          numberOfCreatedProblem ?? this.numberOfCreatedProblem,
      acceptanceRate: acceptanceRate ?? this.acceptanceRate,
      numberOfSolvedProblemsByDifficulty:
          numberOfSolvedProblemsByDifficulty ??
          this.numberOfSolvedProblemsByDifficulty,
      numberOfSolvedProblemsByTag:
          numberOfSolvedProblemsByTag ?? this.numberOfSolvedProblemsByTag,
      numberOfSubmissionsByStatus:
          numberOfSubmissionsByStatus ?? this.numberOfSubmissionsByStatus,
    );
  }

  factory UserStatisticsModel.fromJson(Map<String, dynamic> json) {
    return UserStatisticsModel(
      numberOfSolvedProblem: (json["totalSolved"] as num).toInt(),
      numberOfSubmissions: (json["totalAttempts"] as num).toInt(),
      numberOfCreatedProblem: (json["numberOfCreatedProblem"] as num).toInt(),
      acceptanceRate: (json["acceptanceRate"] as num).toDouble(),
      numberOfSolvedProblemsByDifficulty: [
        Tuple2(Difficulty.Easy.name,(json["easySolved"] as num).toInt()),
        Tuple2(Difficulty.Medium.name,(json["mediumSolved"] as num).toInt()),
        Tuple2(Difficulty.Hard.name,(json["hardSolved"] as num).toInt()),
      ],
      numberOfSolvedProblemsByTag: (json["solvedByTag"] as Map<String, dynamic>).entries
          .map((e) => Tuple2(e.key,(e.value as num).toInt()))
          .toList(),
      numberOfSubmissionsByStatus: (json["numberOfSubmissionsByStatus"] as Map<String, dynamic>).entries
          .map((e) => Tuple2(e.key,(e.value as num).toInt()))
          .toList(),
    );
  }
}
