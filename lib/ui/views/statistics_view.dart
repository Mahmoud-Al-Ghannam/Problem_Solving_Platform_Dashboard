import 'dart:math';

import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/ui/widgets/charts/line_chart_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/charts/pie_chart_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_card.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_error_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_progress_indicator.dart';
import 'package:problem_solving_dashboard/view_models/statistics/get_statistics_view_model.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class StatisticsView extends StatefulWidget {
  static const String id = "StatisticsView";

  const StatisticsView({super.key});

  @override
  State<StatisticsView> createState() => _StatisticsViewState();
}

class _StatisticsViewState extends State<StatisticsView> {
  late GetStatisticsViewModel readGetStatisticsViewModel;
  late GetStatisticsViewModel watchGetStatisticsViewModel;

  @override
  void initState() {
    super.initState();

    readGetStatisticsViewModel = context.read<GetStatisticsViewModel>();
    readGetStatisticsViewModel.getStatistics();
  }

  @override
  Widget build(BuildContext context) {
    watchGetStatisticsViewModel = context.watch<GetStatisticsViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Statistics",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body:
          watchGetStatisticsViewModel.state.isLoading
              ? Center(
                child: SizedBox(
                  width: double.infinity,
                  child: CustomProgressIndicator(
                    text: "Loading statistics data ...",
                  ),
                ),
              )
              : watchGetStatisticsViewModel.state.error != null
              ? CustomErrorWidget(
                title: "Failed load statistics",
                content: watchGetStatisticsViewModel.state.error!,
                onRetryTap: () {
                  readGetStatisticsViewModel.getStatistics();
                },
              )
              : _buildBody(),
    );
  }

  Widget _buildBody() {
    var statisticsModel = watchGetStatisticsViewModel.state.statisticsModel;
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    child: _buildNumberOfUsersStatistics(
                      activeCount: statisticsModel?.numberOfActiveUsers ?? 0,
                      inactiveCount:
                          statisticsModel?.numberOfInActiveUsers ?? 0,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _buildOtherStatistics(
                      tagsCount: statisticsModel?.numberOfTags ?? 0,
                      submissionsCount:
                          statisticsModel?.numberOfSubmissions ?? 0,
                      problemsCount: statisticsModel?.numberOfProblems ?? 0,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildNumberOfProblemsByTag()),
                SizedBox(width: 16),
                Expanded(child: _buildNumberOfProblemsByDifficulty()),
                // _buildNumberOfProblemsByDifficulty(),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildNumberOfSubmissionsByCompiler()),
                SizedBox(width: 16),
                Expanded(child: _buildNumberOfSubmissionsByStatus()),
                // _buildNumberOfProblemsByDifficulty(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberOfUsersStatistics({
    required int activeCount,
    required int inactiveCount,
  }) {
    int total = activeCount + inactiveCount;
    return CustomCard(
      title: "Number Of Users",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            children: [
              Text("Total: "),
              Text("$total", style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          Wrap(
            children: [
              Wrap(
                children: [
                  Text("Active: "),
                  Text(
                    "$activeCount",
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(width: 16),
              Wrap(
                children: [
                  Text("Inactive: "),
                  Text(
                    "$inactiveCount",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOtherStatistics({
    required int tagsCount,
    required int submissionsCount,
    required int problemsCount,
  }) {
    return CustomCard(
      title: "Other Statistics",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            children: [
              Text("NO. Submissions: "),
              Text(
                "$submissionsCount",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Wrap(
            children: [
              Text("NO. Tags: "),
              Text("$tagsCount", style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          Wrap(
            children: [
              Text("NO. Problems: "),
              Text(
                "$problemsCount",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNumberOfProblemsByTag() {
    return CustomCard(
      title: "NO. Problems By Tag",
      child: PieChartWidget(
        data:
            watchGetStatisticsViewModel
                .state
                .statisticsModel
                ?.numberOfProblemsByTag
                .map((e) => PieDataItem(x: e.item1, y: e.item2))
                .toList() ??
            [],
      ),
    );
  }

  Widget _buildNumberOfProblemsByDifficulty() {
    return CustomCard(
      title: "NO. Problems By Difficulty",
      child: PieChartWidget(
        data:
            watchGetStatisticsViewModel
                .state
                .statisticsModel
                ?.numberOfProblemsByDifficulty
                .map(
                  (e) => PieDataItem(
                    x: e.item1,
                    y: e.item2,
                    color: difficultyToColor(stringToDifficulty(e.item1)!),
                  ),
                )
                .toList() ??
            [],
      ),
    );
  }

  Widget _buildNumberOfSubmissionsByCompiler() {
    return CustomCard(
      title: "NO. Submissions By Compiler",
      child: PieChartWidget(
        data:
            watchGetStatisticsViewModel
                .state
                .statisticsModel
                ?.numberOfSubmissionsByCompiler
                .map((e) => PieDataItem(x: e.item1, y: e.item2))
                .toList() ??
            [],
      ),
    );
  }

  Widget _buildNumberOfSubmissionsByStatus() {
    return CustomCard(
      title: "NO. Submissions By Status",
      child: PieChartWidget(
        data:
            watchGetStatisticsViewModel
                .state
                .statisticsModel
                ?.numberOfSubmissionsByStatus
                .map(
                  (e) => PieDataItem(
                    x: e.item1,
                    y: e.item2,
                    color: submissionStatusToColor(
                      stringToSubmissionStatus(e.item1)!,
                    ),
                  ),
                )
                .toList() ??
            [],
      ),
    );
  }
}
