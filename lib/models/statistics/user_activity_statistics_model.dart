class ActivityDayModel {
  DateTime date;
  int submissionsCount;
  int level;

  ActivityDayModel(
      {required this.date, required this.level, required this.submissionsCount});
}

class UserActivityStatisticsModel {
  final List<ActivityDayModel> activity;

  UserActivityStatisticsModel({required this.activity});

  UserActivityStatisticsModel copyWith({
    List<ActivityDayModel>? activity,
  }) {
    return UserActivityStatisticsModel(activity: activity ?? this.activity);
  }

  factory UserActivityStatisticsModel.fromJson(Map<String, dynamic> json) {
    return UserActivityStatisticsModel(
      activity: (json["submissionsPerDay"] as Map<String, dynamic>)
          .entries
          .map(
            (e) =>
        ActivityDayModel(
        date: DateTime.parse(e.key),
        submissionsCount: ((e.value as Map<String,
            dynamic>)["submissionCount"] as num).toInt(),
        level: (e.value["level"] as num).toInt(),
        ),
      ).toList(),
    );
  }
}
