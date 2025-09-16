import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_heatmap_calendar/flutter_heatmap_calendar.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/helper_methods.dart';
import 'package:problem_solving_dashboard/services/in_memory_service.dart';
import 'package:problem_solving_dashboard/ui/widgets/bidirectional_scroll_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/charts/pie_chart_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_card.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_progress_indicator.dart';
import 'package:problem_solving_dashboard/ui/widgets/users/profile_user_card_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/users/user_activity_statistics_widget.dart';
import 'package:problem_solving_dashboard/view_models/statistics/get_user_statistics_view_model.dart';
import 'package:problem_solving_dashboard/view_models/user/get_user_by_username_view_model.dart';
import 'package:problem_solving_dashboard/view_models/user/update_user_view_model.dart';
import 'package:provider/provider.dart';

import '../../../constants.dart';
import '../../../models/users/user_model.dart';

class ProfileView extends StatefulWidget {
  static String id = "ProfileView";

  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  late UpdateUserViewModel readUpdateUserViewModel;
  late GetUserByUsernameViewModel readGetUserByUsernameViewModel;
  late GetUserStatisticsViewModel readGetUserStatisticsViewModel,
      watchGetUserStatisticsViewModel;
  late InMemoryService inMemoryService;
  UserModel? user;

  @override
  void initState() {
    super.initState();

    readUpdateUserViewModel = context.read<UpdateUserViewModel>();
    readGetUserByUsernameViewModel = context.read<GetUserByUsernameViewModel>();
    readGetUserStatisticsViewModel = context.read<GetUserStatisticsViewModel>();
    inMemoryService = context.read<InMemoryService>();
  }

  @override
  Widget build(BuildContext context) {
    UpdateUserViewModel watchUpdateUserViewModel =
        context.watch<UpdateUserViewModel>();
    GetUserByUsernameViewModel watchGetUserByUsernameViewModel =
        context.watch<GetUserByUsernameViewModel>();
    watchGetUserStatisticsViewModel =
        context.watch<GetUserStatisticsViewModel>();

    if (user == null &&
        ModalRoute.of(context) != null &&
        ModalRoute.of(context)!.settings.arguments is UserModel) {
      user = ModalRoute.of(context)!.settings.arguments as UserModel;
      readGetUserStatisticsViewModel.getUserStatistics(user?.userID ?? -1);
    }

    String? textLoading = (watchGetUserByUsernameViewModel.isLoading
        ? "Loading user info ..."
        : watchUpdateUserViewModel.isLoading
            ? "Updating user info ..."
            : watchGetUserStatisticsViewModel.state.isLoading
                ? "Loading user statistics ..."
                : null);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: (textLoading != null
          ? SizedBox(
              width: double.infinity,
              child: CustomProgressIndicator(text: textLoading),
            )
          : _buildBody()),
    );
  }

  Widget _buildBody() {
    bool isForLoggedUser = user!.username == inMemoryService.getUsername();
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileUserCardWidget(
            userStatistics:
                watchGetUserStatisticsViewModel.state.userStatisticsModel!,
            user: user!,
            onClearImage: isForLoggedUser == false
                ? null
                : () async {
                    await onClearImage();
                  },
            onEditImage: isForLoggedUser == false
                ? null
                : () async {
                    await onEditImage();
                  },
            showChangePasswordSection: isForLoggedUser,
          ),
          SizedBox(width: 16),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  UserActivityStatisticsWidget(userID: user?.userID ?? -1),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildNumberOfSolvedProblemsByDifficultyChart(),
                      ),
                      SizedBox(width: 16),
                      Expanded(child: _buildNumberOfSolvedProblemsByTagChart()),
                      SizedBox(width: 16),
                      Expanded(child: _buildNumberOfSubmissionsByStatusChart()),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNumberOfSolvedProblemsByTagChart() {
    var userStatistics =
        watchGetUserStatisticsViewModel.state.userStatisticsModel;
    return CustomCard(
      title: "NO. Solved Problems By Tag",
      child: PieChartWidget(
        data: userStatistics?.numberOfSolvedProblemsByTag
                .map((e) => PieDataItem(x: e.item1, y: e.item2))
                .toList() ??
            [],
      ),
    );
  }

  Widget _buildNumberOfSolvedProblemsByDifficultyChart() {
    var userStatistics =
        watchGetUserStatisticsViewModel.state.userStatisticsModel;
    return CustomCard(
      title: "NO. Solved Problems By Difficulty",
      child: PieChartWidget(
        data: userStatistics?.numberOfSolvedProblemsByDifficulty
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

  Widget _buildNumberOfSubmissionsByStatusChart() {
    var userStatistics =
        watchGetUserStatisticsViewModel.state.userStatisticsModel;
    return CustomCard(
      title: "NO. Submissions By Status",
      child: PieChartWidget(
        data: userStatistics?.numberOfSubmissionsByStatus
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

  Future<void> onEditImage() async {
    File? imageFile = await pickImageFile();
    if (imageFile != null) {
      await readUpdateUserViewModel.updateUser(imageFile);
      await readGetUserByUsernameViewModel.getUserByUsername(user!.username);
      user = readGetUserByUsernameViewModel.user;
    }
  }

  Future<void> onClearImage() async {
    await readUpdateUserViewModel.updateUser(null);
    user = user!.copyWith(clearImage: true);
    setState(() {});
  }
}
