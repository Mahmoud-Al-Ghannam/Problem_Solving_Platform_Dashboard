import 'dart:core';
import 'dart:core';
import 'dart:core';

import 'package:tuple/tuple.dart';

class StatisticsModel {
  final int numberOfProblems,
      numberOfSubmissions,
      numberOfTags,
      numberOfActiveUsers,
      numberOfInActiveUsers;


  final List<Tuple2<String,int>> numberOfProblemsByDifficulty;
  final List<Tuple2<String,int>> numberOfProblemsByTag;
  final List<Tuple2<String,int>>
  numberOfSubmissionsByCompiler;
  final List<Tuple2<String,int>> numberOfSubmissionsByStatus;

  const StatisticsModel({
    required this.numberOfProblems,
    required this.numberOfSubmissions,
    required this.numberOfTags,
    required this.numberOfActiveUsers,
    required this.numberOfInActiveUsers,
    required this.numberOfProblemsByDifficulty,
    required this.numberOfProblemsByTag,
    required this.numberOfSubmissionsByCompiler,
    required this.numberOfSubmissionsByStatus,
  });

  StatisticsModel copyWith({
    int? numberOfProblems,
    int? numberOfSubmissions,
    int? numberOfTags,
    int? numberOfActiveUsers,
    int? numberOfInActiveUsers,

    List<Tuple2<String,int>>? numberOfProblemsByDifficulty,
    List<Tuple2<String,int>>? numberOfProblemsByTag,
    List<Tuple2<String,int>>? numberOfSubmissionsByCompiler,
    List<Tuple2<String,int>>? numberOfSubmissionsByStatus,
  }) {
    return StatisticsModel(
      numberOfProblems: numberOfProblems ?? this.numberOfProblems,
      numberOfSubmissions: numberOfSubmissions ?? this.numberOfSubmissions,
      numberOfTags: numberOfTags ?? this.numberOfTags,
      numberOfActiveUsers: numberOfActiveUsers ?? this.numberOfActiveUsers,
      numberOfInActiveUsers:
          numberOfInActiveUsers ?? this.numberOfInActiveUsers,
      numberOfProblemsByDifficulty:
          numberOfProblemsByDifficulty ?? this.numberOfProblemsByDifficulty,
      numberOfProblemsByTag:
          numberOfProblemsByTag ?? this.numberOfProblemsByTag,
      numberOfSubmissionsByCompiler:
          numberOfSubmissionsByCompiler ?? this.numberOfSubmissionsByCompiler,
      numberOfSubmissionsByStatus:
          numberOfSubmissionsByStatus ?? this.numberOfSubmissionsByStatus,
    );
  }

  factory StatisticsModel.fromJson(Map<String, dynamic> json) {
    return StatisticsModel(
      numberOfProblems: (json["numberOfProblems"] as num).toInt(),
      numberOfSubmissions: (json["numberOfSubmissions"] as num).toInt(),
      numberOfTags: (json["numberOfTags"] as num).toInt(),
      numberOfActiveUsers: (json["numberOfActiveUsers"] as num).toInt(),
      numberOfInActiveUsers: (json["numberOfInActiveUsers"] as num).toInt(),
      numberOfProblemsByTag:
          (json["numberOfProblemsByTag"] as Map<String, dynamic>).entries
              .map((e) => Tuple2(e.key,(e.value as num).toInt()))
              .toList(),
      numberOfProblemsByDifficulty:
          (json["numberOfProblemsByDifficulty"] as Map<String, dynamic>).entries
              .map((e) => Tuple2(e.key,(e.value as num).toInt()))
              .toList(),
      numberOfSubmissionsByCompiler:
          (json["numberOfSubmissionsByCompiler"] as Map<String, dynamic>).entries
              .map((e) => Tuple2(e.key,(e.value as num).toInt()))
              .toList(),
      numberOfSubmissionsByStatus:
          (json["numberOfSubmissionsByStatus"] as Map<String, dynamic>).entries
              .map((e) => Tuple2(e.key,(e.value as num).toInt()))
              .toList(),
    );
  }
}
