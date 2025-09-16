import 'package:flutter/material.dart';
import 'package:flutter_heatmap_calendar/flutter_heatmap_calendar.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_error_widget.dart';
import 'package:problem_solving_dashboard/view_models/statistics/get_user_activity_statistics_view_model.dart';
import 'package:provider/provider.dart';

import '../bidirectional_scroll_widget.dart';
import '../custom_card.dart';
import '../custom_progress_indicator.dart';

class UserActivityStatisticsWidget extends StatefulWidget {
  final int userID;

  const UserActivityStatisticsWidget({super.key, required this.userID});

  @override
  State<UserActivityStatisticsWidget> createState() =>
      _UserActivityStatisticsWidgetState();
}

class _UserActivityStatisticsWidgetState
    extends State<UserActivityStatisticsWidget> {
  late GetUserActivityStatisticsViewModel
      readGetUserActivityStatisticsViewModel,
      watchGetUserActivityStatisticsViewModel;

  @override
  void initState() {
    super.initState();

    readGetUserActivityStatisticsViewModel =
        context.read<GetUserActivityStatisticsViewModel>();

    readGetUserActivityStatisticsViewModel.getUserActivityStatistics(
      widget.userID,
    );
  }

  @override
  Widget build(BuildContext context) {
    watchGetUserActivityStatisticsViewModel =
        context.watch<GetUserActivityStatisticsViewModel>();

    return watchGetUserActivityStatisticsViewModel.state.isLoading
        ? SizedBox(
            width: double.infinity,
            child: CustomProgressIndicator(
              text: "Loading user activity statistics ...",
            ),
          )
        : watchGetUserActivityStatisticsViewModel.state.error != null
            ? CustomErrorWidget(
                title: "Failed Loading user activity statistics",
                content: watchGetUserActivityStatisticsViewModel.state.error
                    .toString(),
                onRetryTap: () {
                  readGetUserActivityStatisticsViewModel
                      .getUserActivityStatistics(
                    widget.userID,
                  );
                },
              )
            : _buildBody();
  }

  Widget _buildBody() {
    var activity = watchGetUserActivityStatisticsViewModel
        .state.userActivityStatisticsModel!.activity;
    Map<DateTime, int> activityMap =
        Map.fromEntries(activity.map((e) => MapEntry(e.date, e.level)));

    return CustomCard(
      title: "Daily Activity",
      child: Center(
        child: BidirectionalScrollWidget(
          child: HeatMap(
            datasets: activityMap,
            startDate: DateTime(2025, 1, 1),
            colorMode: ColorMode.color,
            scrollable: true,
            borderRadius: 4,
            defaultColor: Colors.grey.shade200,
            colorsets: {
              0: Colors.blue.shade50,
              1: Colors.blue.shade100,
              2: Colors.blue.shade200,
              3: Colors.blue.shade300,
              4: Colors.blue.shade400,
              5: Colors.blue.shade500,
            },
            onClick: (value) {
              if (activityMap[value] == null) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Level:  ${activityMap[value]} at $value"),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
